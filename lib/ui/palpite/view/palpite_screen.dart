import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/palpite/palpite_repository.dart';
import '../../../data/repositories/rodada/rodada_repository.dart';
import '../../../domain/models/partida.dart';
import '../../core/ui/app_drawer.dart';
import '../../core/ui/loading_overlay.dart';
import '../view_model/palpite_view_model.dart';

class PalpiteScreen extends StatelessWidget {
  const PalpiteScreen({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => PalpiteViewModel(
        palpiteRepository: ctx.read<PalpiteRepository>(),
        rodadaRepository: ctx.read<RodadaRepository>(),
        slug: slug,
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text('Palpites')),
        drawer: const AppDrawer(),
        body: Consumer<PalpiteViewModel>(
          builder: (context, vm, _) {
            return LoadingOverlay(
              visible: vm.loadingRodadas || vm.saving,
              child: _PalpiteBody(vm: vm),
            );
          },
        ),
      ),
    );
  }
}

class _PalpiteBody extends StatelessWidget {
  const _PalpiteBody({required this.vm});

  final PalpiteViewModel vm;

  @override
  Widget build(BuildContext context) {
    if (vm.loadingRodadas) {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: DropdownButtonFormField<int>(
                initialValue: vm.selectedRound,
                items: vm.rodadas
                    .map((r) =>
                        DropdownMenuItem(value: r.round, child: Text(r.name)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) vm.selectRound(v);
                },
                decoration: const InputDecoration(
                  labelText: 'Escolha a rodada...',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: FilledButton(
            onPressed: vm.saving
                ? null
                : () async {
                    final ok = await vm.seedMatches();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(ok
                            ? 'Palpites adicionados.'
                            : (vm.error ?? 'Falha ao adicionar.')),
                      ),
                    );
                  },
            child: const Text('Adicionar'),
          ),
        ),
        Expanded(
          child: vm.loadingMatches
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: vm.matches.length,
                  itemBuilder: (context, i) =>
                      _PalpiteRow(partida: vm.matches[i], vm: vm),
                ),
        ),
      ],
    );
  }
}

class _PalpiteRow extends StatefulWidget {
  const _PalpiteRow({required this.partida, required this.vm});

  final Partida partida;
  final PalpiteViewModel vm;

  @override
  State<_PalpiteRow> createState() => _PalpiteRowState();
}

class _PalpiteRowState extends State<_PalpiteRow> {
  late final TextEditingController _homeCtrl;
  late final TextEditingController _awayCtrl;

  @override
  void initState() {
    super.initState();
    _homeCtrl = TextEditingController(
      text: widget.partida.homeScore?.toString() ?? '',
    );
    _awayCtrl = TextEditingController(
      text: widget.partida.awayScore?.toString() ?? '',
    );
  }

  @override
  void didUpdateWidget(covariant _PalpiteRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newHome = widget.partida.homeScore?.toString() ?? '';
    final newAway = widget.partida.awayScore?.toString() ?? '';
    if (_homeCtrl.text != newHome) _homeCtrl.text = newHome;
    if (_awayCtrl.text != newAway) _awayCtrl.text = newAway;
  }

  @override
  void dispose() {
    _homeCtrl.dispose();
    _awayCtrl.dispose();
    super.dispose();
  }

  bool get _isClosed {
    final round = widget.vm.selectedRodada;
    if (round == null) return false;
    final closed = DateTime.tryParse(round.closed);
    if (closed == null) return false;
    return DateTime.now().isAfter(closed);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.partida;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              '${p.formatedStartDate} ${p.startTime}',
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _team(p.homeLogo, p.homeTeam)),
                SizedBox(
                  width: 48,
                  child: TextField(
                    controller: _homeCtrl,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    enabled: !_isClosed,
                    decoration: const InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 4),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text('X'),
                ),
                SizedBox(
                  width: 48,
                  child: TextField(
                    controller: _awayCtrl,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    enabled: !_isClosed,
                    decoration: const InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 4),
                    ),
                  ),
                ),
                Expanded(child: _team(p.awayLogo, p.awayTeam)),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: _isClosed
                    ? null
                    : () async {
                        final home = int.tryParse(_homeCtrl.text);
                        final away = int.tryParse(_awayCtrl.text);
                        if (home == null || away == null) return;
                        final ok = await widget.vm.saveScore(
                          matchId: widget.partida.id,
                          homeScore: home,
                          awayScore: away,
                        );
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(ok
                                ? 'Palpite salvo.'
                                : (widget.vm.error ?? 'Erro')),
                          ),
                        );
                      },
                icon: const Icon(Icons.save_outlined),
                label: const Text('Salvar'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _team(String logo, String name) {
    return Column(
      children: [
        SizedBox(
          height: 40,
          child: Image.network(
            logo,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.sports_soccer, size: 32),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
