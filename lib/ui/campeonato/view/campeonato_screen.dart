import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/campeonato/campeonato_repository.dart';
import '../../core/ui/app_drawer.dart';
import '../view_model/campeonato_view_model.dart';

class CampeonatoScreen extends StatelessWidget {
  const CampeonatoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => CampeonatoViewModel(
        repository: ctx.read<CampeonatoRepository>(),
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text('Classificação')),
        drawer: const AppDrawer(),
        body: Consumer<CampeonatoViewModel>(
          builder: (context, vm, _) {
            if (vm.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (vm.error != null) {
              return Center(child: Text('Erro: ${vm.error}'));
            }
            return Column(
              children: [
                const Card(
                  margin: EdgeInsets.all(12),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.emoji_events, color: Colors.green),
                        SizedBox(width: 12),
                        Expanded(
                          flex: 4,
                          child: Text('Competidor',
                              style: TextStyle(fontWeight: FontWeight.w600)),
                        ),
                        SizedBox(
                          width: 48,
                          child: Text('Rod.', textAlign: TextAlign.right),
                        ),
                        SizedBox(
                          width: 48,
                          child: Text('Tot.', textAlign: TextAlign.right),
                        ),
                        SizedBox(
                          width: 48,
                          child: Text('Col.', textAlign: TextAlign.right),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: vm.entries.length,
                    itemBuilder: (context, i) {
                      final e = vm.entries[i];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.emoji_events,
                                  color: Colors.green),
                              const SizedBox(width: 12),
                              Expanded(flex: 4, child: Text(e.nick)),
                              SizedBox(
                                width: 48,
                                child: Text('${e.rodada}',
                                    textAlign: TextAlign.right),
                              ),
                              SizedBox(
                                width: 48,
                                child: Text('${e.total}',
                                    textAlign: TextAlign.right),
                              ),
                              SizedBox(
                                width: 48,
                                child: Text('${i + 1}',
                                    textAlign: TextAlign.right),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
