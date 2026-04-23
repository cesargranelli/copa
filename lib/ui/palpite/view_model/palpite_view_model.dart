import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/palpite/palpite_repository.dart';
import '../../../data/repositories/rodada/rodada_repository.dart';
import '../../../domain/models/partida.dart';
import '../../../domain/models/rodada.dart';

class PalpiteViewModel extends ChangeNotifier {
  PalpiteViewModel({
    required PalpiteRepository palpiteRepository,
    required RodadaRepository rodadaRepository,
    required String slug,
  })  : _palpiteRepository = palpiteRepository,
        _rodadaRepository = rodadaRepository,
        _slug = slug {
    _load();
  }

  final PalpiteRepository _palpiteRepository;
  final RodadaRepository _rodadaRepository;
  final String _slug;

  List<Rodada> _rodadas = [];
  int _selectedRound = 1;
  List<Partida> _matches = [];
  bool _loadingRodadas = true;
  bool _loadingMatches = false;
  bool _saving = false;
  String? _error;
  StreamSubscription<List<Partida>>? _matchesSub;

  List<Rodada> get rodadas => _rodadas;
  int get selectedRound => _selectedRound;
  List<Partida> get matches => _matches;
  bool get loadingRodadas => _loadingRodadas;
  bool get loadingMatches => _loadingMatches;
  bool get saving => _saving;
  String? get error => _error;

  Rodada? get selectedRodada {
    for (final r in _rodadas) {
      if (r.round == _selectedRound) return r;
    }
    return null;
  }

  Future<void> _load() async {
    try {
      _rodadas = await _rodadaRepository.fetchAll();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loadingRodadas = false;
      notifyListeners();
    }
    selectRound(_selectedRound);
  }

  void selectRound(int round) {
    _selectedRound = round;
    _matchesSub?.cancel();
    _loadingMatches = true;
    notifyListeners();
    _matchesSub = _palpiteRepository
        .watchHunches(slug: _slug, round: round)
        .listen((data) {
      _matches = data;
      _loadingMatches = false;
      notifyListeners();
    }, onError: (Object e) {
      _error = e.toString();
      _loadingMatches = false;
      notifyListeners();
    });
  }

  Future<bool> seedMatches() async {
    _saving = true;
    _error = null;
    notifyListeners();
    try {
      await _palpiteRepository.seedHunches(
        slug: _slug,
        round: _selectedRound,
      );
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _saving = false;
      notifyListeners();
    }
  }

  Future<bool> saveScore({
    required int matchId,
    required int homeScore,
    required int awayScore,
  }) async {
    _saving = true;
    _error = null;
    notifyListeners();
    try {
      await _palpiteRepository.updateScore(
        slug: _slug,
        round: _selectedRound,
        matchId: matchId,
        homeScore: homeScore,
        awayScore: awayScore,
      );
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _saving = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _matchesSub?.cancel();
    super.dispose();
  }
}
