import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../routing/app_router.dart';
import '../data/resultado_repository.dart';
import '../../palpite/data/rodada_repository.dart';

part 'resultado_page.g.dart';

/// Provider for the currently selected round ID in resultados
@riverpod
class SelectedResultadoRoundId extends _$SelectedResultadoRoundId {
  @override
  String build() => '1';

  void set(String value) => state = value;
}

/// Provider that watches match results for the selected round
@riverpod
Stream<List<Map<String, dynamic>>> resultados(Ref ref) {
  final roundId = ref.watch(selectedResultadoRoundIdProvider);
  return ref.watch(resultadoRepositoryProvider).watchResultados(roundId);
}

class ResultadoPage extends ConsumerStatefulWidget {
  const ResultadoPage({super.key});

  @override
  ConsumerState<ResultadoPage> createState() => _ResultadoPageState();
}

class _ResultadoPageState extends ConsumerState<ResultadoPage> {
  String _selectedRound = 'Rodada 1';

  String _roundNameToId(String name) {
    switch (name) {
      case 'Rodada 1':
        return '1';
      case 'Rodada 2':
        return '2';
      case 'Rodada 3':
        return '3';
      case 'Oitavas 1/8':
        return '4';
      case 'Quartas 1/4':
        return '5';
      case 'Semifinais':
        return '6';
      case 'Final':
        return '7';
      default:
        return '1';
    }
  }

  void _onRoundChanged(String? value) {
    if (value == null) return;
    setState(() => _selectedRound = value);
    ref
        .read(selectedResultadoRoundIdProvider.notifier)
        .set(_roundNameToId(value));
  }

  @override
  Widget build(BuildContext context) {
    final rodadasAsync = ref.watch(rodadasStreamProvider);
    final resultadosAsync = ref.watch(resultadosProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Resultados')),
      body: Column(
        children: [
          // Round selector
          Card(
            margin: const EdgeInsets.all(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: rodadasAsync.when(
                data: (rodadas) => DropdownButton<String>(
                  value: _selectedRound,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: rodadas.map((r) {
                    return DropdownMenuItem<String>(
                      value: r.name,
                      child: Text(r.name),
                    );
                  }).toList(),
                  onChanged: _onRoundChanged,
                ),
                loading: () => const Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),
                error: (e, _) => Text('Erro: $e'),
              ),
            ),
          ),
          // Results list
          Expanded(
            child: resultadosAsync.when(
              data: (jogos) {
                if (jogos.isEmpty) {
                  return const Center(
                    child: Text('Nenhum resultado encontrado.'),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: jogos.length,
                  itemBuilder: (context, index) {
                    final jogo = jogos[index];
                    return Card(
                      child: InkWell(
                        onTap: () {
                          context.pushNamed(AppRoute.aposta.name, extra: jogo);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text(
                                '${jogo['formatedStartDate'] ?? ''} ${jogo['startTime'] ?? ''}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  // Home team
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      children: [
                                        if ((jogo['homeLogo'] ?? '')
                                            .toString()
                                            .isNotEmpty)
                                          Image.network(
                                            jogo['homeLogo'],
                                            width: 40,
                                            height: 40,
                                            errorBuilder: (_, __, ___) =>
                                                const Icon(
                                                  Icons.shield,
                                                  size: 40,
                                                ),
                                          ),
                                        const SizedBox(height: 4),
                                        Text(
                                          jogo['homeTeam'] ?? '',
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Home score
                                  SizedBox(
                                    width: 40,
                                    child: Text(
                                      '${jogo['homeScore'] ?? '-'}',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const Text(
                                    'X',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  // Away score
                                  SizedBox(
                                    width: 40,
                                    child: Text(
                                      '${jogo['awayScore'] ?? '-'}',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  // Away team
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      children: [
                                        if ((jogo['awayLogo'] ?? '')
                                            .toString()
                                            .isNotEmpty)
                                          Image.network(
                                            jogo['awayLogo'],
                                            width: 40,
                                            height: 40,
                                            errorBuilder: (_, __, ___) =>
                                                const Icon(
                                                  Icons.shield,
                                                  size: 40,
                                                ),
                                          ),
                                        const SizedBox(height: 4),
                                        Text(
                                          jogo['awayTeam'] ?? '',
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Erro: $e')),
            ),
          ),
        ],
      ),
    );
  }
}
