import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/resultado/resultado_repository.dart';
import '../../../data/repositories/rodada/rodada_repository.dart';
import '../../../domain/models/partida.dart';
import '../../../domain/models/rodada.dart';

class ResultadoViewModel extends ChangeNotifier {
  ResultadoViewModel({
    required ResultadoRepository resultadoRepository,
    required RodadaRepository rodadaRepository,
  })  : _resultadoRepository = resultadoRepository,
        _rodadaRepository = rodadaRepository {
    _load();
  }

  final ResultadoRepository _resultadoRepository;
  final RodadaRepository _rodadaRepository;

  List<Rodada> _rodadas = [];
  int _selectedRound = 1;
  List<Partida> _partidas = [];
  bool _loading = true;
  bool _refreshing = false;
  String? _error;
  StreamSubscription<List<Partida>>? _sub;

  List<Rodada> get rodadas => _rodadas;
  int get selectedRound => _selectedRound;
  List<Partida> get partidas => _partidas;
  bool get loading => _loading;
  bool get refreshing => _refreshing;
  String? get error => _error;

  Future<void> _load() async {
    try {
      _rodadas = await _rodadaRepository.fetchAll();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
    selectRound(_selectedRound);
  }

  void selectRound(int round) {
    _selectedRound = round;
    _sub?.cancel();
    _sub = _resultadoRepository.watchResultsByRound(round).listen((data) {
      _partidas = data;
      notifyListeners();
    }, onError: (Object e) {
      _error = e.toString();
      notifyListeners();
    });
    notifyListeners();
  }

  Future<void> refresh() async {
    _refreshing = true;
    _error = null;
    notifyListeners();
    try {
      await _resultadoRepository.seedOrUpdate(_selectedRound);
    } catch (e) {
      _error = e.toString();
    } finally {
      _refreshing = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
