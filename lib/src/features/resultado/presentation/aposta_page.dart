import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/resultado_repository.dart';

class ApostaPage extends ConsumerWidget {
  const ApostaPage({super.key, required this.jogo});

  final Map<String, dynamic> jogo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchId = jogo['id'] as int? ?? 0;
    final round = jogo['round'] as int? ?? 0;

    final apostasAsync = ref.watch(
      StreamProvider.autoDispose<List<Map<String, dynamic>>>((ref) {
        return ref
            .watch(resultadoRepositoryProvider)
            .watchApostas(matchId, round);
      }),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Apostas')),
      body: apostasAsync.when(
        data: (apostas) {
          if (apostas.isEmpty) {
            return const Center(
              child: Text('Nenhuma aposta encontrada para este jogo.'),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: apostas.length,
            itemBuilder: (context, index) {
              final aposta = apostas[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Text(
                        '${aposta['nickname'] ?? ''} - gravado em ${aposta['updateFormatted'] ?? ''}',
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
                                if ((aposta['homeLogo'] ?? '')
                                    .toString()
                                    .isNotEmpty)
                                  Image.network(
                                    aposta['homeLogo'],
                                    width: 40,
                                    height: 40,
                                    errorBuilder: (_, __, ___) =>
                                        const Icon(Icons.shield, size: 40),
                                  ),
                                const SizedBox(height: 4),
                                Text(
                                  aposta['homeTeam'] ?? '',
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
                              '${aposta['homeScore'] ?? '-'}',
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
                              '${aposta['awayScore'] ?? '-'}',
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
                                if ((aposta['awayLogo'] ?? '')
                                    .toString()
                                    .isNotEmpty)
                                  Image.network(
                                    aposta['awayLogo'],
                                    width: 40,
                                    height: 40,
                                    errorBuilder: (_, __, ___) =>
                                        const Icon(Icons.shield, size: 40),
                                  ),
                                const SizedBox(height: 4),
                                Text(
                                  aposta['awayTeam'] ?? '',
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
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erro: $e')),
      ),
    );
  }
}
