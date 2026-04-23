import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/aposta/aposta_repository.dart';
import '../../../domain/models/partida.dart';
import '../../core/ui/match_card.dart';
import '../view_model/aposta_view_model.dart';

class ApostaScreen extends StatelessWidget {
  const ApostaScreen({super.key, required this.jogo});

  final Partida jogo;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => ApostaViewModel(
        apostaRepository: ctx.read<ApostaRepository>(),
        jogo: jogo,
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text('Apostas')),
        body: Consumer<ApostaViewModel>(
          builder: (context, vm, _) {
            if (vm.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (vm.error != null) {
              return Center(child: Text('Erro: ${vm.error}'));
            }
            if (vm.apostas.isEmpty) {
              return const Center(
                child: Text('Nenhum palpite registrado para essa partida.'),
              );
            }
            return ListView.builder(
              itemCount: vm.apostas.length,
              itemBuilder: (context, i) {
                final aposta = vm.apostas[i];
                return MatchCard(
                  partida: aposta.partida,
                  trailing: Text(
                    '${aposta.nickname} gravado em ${aposta.update}',
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
