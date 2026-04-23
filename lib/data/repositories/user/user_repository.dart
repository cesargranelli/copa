import '../../../domain/models/app_user.dart';
import '../../services/firestore_service.dart';

/// Persists and reads [AppUser] documents from the `users` collection.
class UserRepository {
  UserRepository({required FirestoreService firestore})
      : _firestore = firestore;

  final FirestoreService _firestore;

  Future<void> create(AppUser user) =>
      _firestore.db.collection('users').doc(user.uid).set(user.toMap());

  Future<AppUser?> fetchByUid(String uid) async {
    final snap = await _firestore.db.collection('users').doc(uid).get();
    if (!snap.exists) return null;
    return AppUser.fromMap(snap.data()!);
  }

  Stream<AppUser?> watchByUid(String uid) {
    return _firestore.db.collection('users').doc(uid).snapshots().map((snap) {
      final data = snap.data();
      if (data == null) return null;
      return AppUser.fromMap(data);
    });
  }

  Future<bool> exists(String slug) async {
    final query = await _firestore.db
        .collection('users')
        .where('slug', isEqualTo: slug)
        .limit(1)
        .get();
    return query.docs.isNotEmpty;
  }
}
