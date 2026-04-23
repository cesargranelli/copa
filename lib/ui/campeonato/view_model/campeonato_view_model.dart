import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/campeonato/campeonato_repository.dart';
import '../../../domain/models/campeonato_entry.dart';

class CampeonatoViewModel extends ChangeNotifier {
  CampeonatoViewModel({required CampeonatoRepository repository})
      : _repository = repository {
    _sub = _repository.watchRanking().listen((list) {
      _entries = list;
      _loading = false;
      notifyListeners();
    }, onError: (Object e) {
      _error = e.toString();
      _loading = false;
      notifyListeners();
    });
  }

  final CampeonatoRepository _repository;
  StreamSubscription<List<CampeonatoEntry>>? _sub;

  List<CampeonatoEntry> _entries = [];
  bool _loading = true;
  String? _error;

  List<CampeonatoEntry> get entries => _entries;
  bool get loading => _loading;
  String? get error => _error;

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
