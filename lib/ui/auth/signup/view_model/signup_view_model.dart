import 'package:flutter/foundation.dart';

import '../../../../data/repositories/auth/auth_repository.dart';
import '../../../../data/repositories/user/user_repository.dart';
import '../../../../domain/models/app_user.dart';
import '../../../../utils/slug.dart';

class SignUpViewModel extends ChangeNotifier {
  SignUpViewModel({
    required AuthRepository authRepository,
    required UserRepository userRepository,
  })  : _authRepository = authRepository,
        _userRepository = userRepository;

  final AuthRepository _authRepository;
  final UserRepository _userRepository;

  bool _loading = false;
  String? _errorMessage;
  AppUser? _createdUser;

  bool get loading => _loading;
  String? get errorMessage => _errorMessage;
  AppUser? get createdUser => _createdUser;

  Future<AppUser?> signUp({
    required String name,
    required String nickname,
    required String email,
    required String password,
  }) async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final slug = slugify(nickname);
      final taken = await _userRepository.exists(slug);
      if (taken) {
        _errorMessage = 'O time $nickname já está sendo usado em outra conta!';
        return null;
      }

      final firebaseUser = await _authRepository.signUp(
        email: email,
        password: password,
      );

      final newUser = AppUser(
        uid: firebaseUser.uid,
        email: email,
        name: name,
        nickname: nickname,
        slug: slug,
      );
      await _userRepository.create(newUser);
      _createdUser = newUser;
      return newUser;
    } catch (e) {
      _errorMessage = e.toString();
      return null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
