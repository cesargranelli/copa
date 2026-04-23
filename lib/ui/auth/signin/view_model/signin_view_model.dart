import 'package:flutter/foundation.dart';

import '../../../../data/repositories/auth/auth_repository.dart';
import '../../../../data/repositories/user/user_repository.dart';
import '../../../../domain/models/app_user.dart';

class SignInViewModel extends ChangeNotifier {
  SignInViewModel({
    required AuthRepository authRepository,
    required UserRepository userRepository,
  })  : _authRepository = authRepository,
        _userRepository = userRepository;

  final AuthRepository _authRepository;
  final UserRepository _userRepository;

  bool _loading = false;
  String? _errorMessage;
  AppUser? _user;

  bool get loading => _loading;
  String? get errorMessage => _errorMessage;
  AppUser? get user => _user;

  Future<AppUser?> signIn({
    required String email,
    required String password,
  }) async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final firebaseUser =
          await _authRepository.signIn(email: email, password: password);
      final user = await _userRepository.fetchByUid(firebaseUser.uid);
      _user = user;
      return user;
    } catch (e) {
      _errorMessage = _humanize(e);
      return null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  String _humanize(Object e) {
    final msg = e.toString();
    return msg.replaceFirst('Exception: ', '');
  }
}
