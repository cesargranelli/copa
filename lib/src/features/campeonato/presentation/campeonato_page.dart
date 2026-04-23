import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/campeonato_repository.dart';

class CampeonatoPage extends ConsumerWidget {
  const CampeonatoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rankingAsync = ref.watch(rankingStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Classificação'),
      ),
      body: Column(
        children: [
          const Card(
            margin: EdgeInsets.all(8),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Icon(Icons.emoji_events, color: Colors.green),
                  SizedBox(width: 16),
                  Expanded(flex: 3, child: Text('Competidor', style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(child: Text('Rod.', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(child: Text('Tot.', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(child: Text('Col.', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
                ],
              ),
            ),
          ),
          Expanded(
            child: rankingAsync.when(
              data: (ranking) {
                if (ranking.isEmpty) {
                  return const Center(child: Text('Nenhuma classificação encontrada.'));
                }
                return ListView.builder(
                  itemCount: ranking.length,
                  itemBuilder: (context, index) {
                    final item = ranking[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            const Icon(Icons.emoji_events, color: Colors.green),
                            const SizedBox(width: 16),
                            Expanded(flex: 3, child: Text(item['nick'] ?? '')),
                            Expanded(child: Text('${item['rodada'] ?? 0}', textAlign: TextAlign.right)),
                            Expanded(child: Text('${item['total'] ?? 0}', textAlign: TextAlign.right)),
                            Expanded(child: Text('${index + 1}', textAlign: TextAlign.right)),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text('Erro: $e')),
            ),
          ),
        ],
      ),
    );
  }
}
