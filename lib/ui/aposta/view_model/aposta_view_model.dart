import 'package:flutter/foundation.dart';

import '../../../data/repositories/aposta/aposta_repository.dart';
import '../../../domain/models/aposta.dart';
import '../../../domain/models/partida.dart';

class ApostaViewModel extends ChangeNotifier {
  ApostaViewModel({
    required ApostaRepository apostaRepository,
    required this.jogo,
  }) : _repository = apostaRepository {
    _load();
  }

  final ApostaRepository _repository;
  final Partida jogo;

  List<Aposta> _apostas = [];
  bool _loading = true;
  String? _error;

  List<Aposta> get apostas => _apostas;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> _load() async {
    try {
      _apostas = await _repository.fetchApostasForMatch(jogo);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
