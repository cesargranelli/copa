import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/resultado/resultado_repository.dart';
import '../../../data/repositories/rodada/rodada_repository.dart';
import '../../../domain/models/partida.dart';
import '../../../routing/routes.dart';
import '../../core/ui/app_drawer.dart';
import '../../core/ui/loading_overlay.dart';
import '../../core/ui/match_card.dart';
import '../view_model/resultado_view_model.dart';

class ResultadoScreen extends StatelessWidget {
  const ResultadoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => ResultadoViewModel(
        resultadoRepository: ctx.read<ResultadoRepository>(),
        rodadaRepository: ctx.read<RodadaRepository>(),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Resultados'),
          actions: [
            Builder(
              builder: (context) {
                return IconButton(
                  tooltip: 'Atualizar',
                  icon: const Icon(Icons.refresh),
                  onPressed: () =>
                      context.read<ResultadoViewModel>().refresh(),
                );
              },
            ),
          ],
        ),
        drawer: const AppDrawer(),
        body: Consumer<ResultadoViewModel>(
          builder: (context, vm, _) {
            return LoadingOverlay(
              visible: vm.loading || vm.refreshing,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        child: DropdownButtonFormField<int>(
                          initialValue: vm.selectedRound,
                          items: vm.rodadas
                              .map((r) => DropdownMenuItem(
                                  value: r.round, child: Text(r.name)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) vm.selectRound(v);
                          },
                          decoration: const InputDecoration(
                            labelText: 'Escolha uma rodada...',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: vm.partidas.length,
                      itemBuilder: (context, i) {
                        final partida = vm.partidas[i];
                        return MatchCard(
                          partida: partida,
                          onTap: () => _openApostas(context, partida),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _openApostas(BuildContext context, Partida p) {
    context.push(Routes.apostasForMatch(p.round, p.id));
  }
}
