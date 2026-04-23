import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/user/user_repository.dart';
import '../../../domain/models/app_user.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({
    required UserRepository userRepository,
    required String uid,
  })  : _userRepository = userRepository,
        _uid = uid {
    _load();
  }

  final UserRepository _userRepository;
  final String _uid;

  AppUser? _user;
  bool _loading = true;
  String? _error;

  AppUser? get user => _user;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> _load() async {
    try {
      _user = await _userRepository.fetchByUid(_uid);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
