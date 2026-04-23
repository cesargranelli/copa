import 'package:firebase_auth/firebase_auth.dart';

import '../../services/auth_service.dart';

/// Authentication repository. Exposes a high-level, UI-friendly API that
/// wraps [AuthService] — repositories are the only place the UI/view_model
/// layer talks to for auth.
class AuthRepository {
  AuthRepository({required AuthService authService}) : _authService = authService;

  final AuthService _authService;

  Stream<User?> authStateChanges() => _authService.authStateChanges();

  User? get currentUser => _authService.currentUser;

  String? get currentUid => _authService.currentUser?.uid;

  Future<User> signIn({required String email, required String password}) async {
    final cred =
        await _authService.signIn(email: email, password: password);
    final user = cred.user;
    if (user == null) {
      throw FirebaseAuthException(code: 'unknown', message: 'Credencial nula');
    }
    return user;
  }

  Future<User> signUp({required String email, required String password}) async {
    final cred =
        await _authService.createUser(email: email, password: password);
    final user = cred.user;
    if (user == null) {
      throw FirebaseAuthException(code: 'unknown', message: 'Credencial nula');
    }
    return user;
  }

  Future<void> signOut() => _authService.signOut();
}
