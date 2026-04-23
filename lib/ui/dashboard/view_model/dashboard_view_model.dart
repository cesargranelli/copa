import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/user/user_repository.dart';
import '../../../domain/models/app_user.dart';

class DashboardViewModel extends ChangeNotifier {
  DashboardViewModel({
    required UserRepository userRepository,
    required String uid,
  })  : _userRepository = userRepository,
        _uid = uid {
    _sub = _userRepository.watchByUid(_uid).listen((user) {
      _user = user;
      _loading = false;
      notifyListeners();
    }, onError: (Object e) {
      _error = e.toString();
      _loading = false;
      notifyListeners();
    });
  }

  final UserRepository _userRepository;
  final String _uid;
  StreamSubscription<AppUser?>? _sub;

  AppUser? _user;
  bool _loading = true;
  String? _error;

  AppUser? get user => _user;
  bool get loading => _loading;
  String? get error => _error;

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
