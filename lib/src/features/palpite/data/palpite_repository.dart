import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../authentication/data/user_repository.dart';

class PalpiteRepository {
  PalpiteRepository(this._firestore);
  final FirebaseFirestore _firestore;

  /// Watch the user's hunches for a given round
  Stream<List<Map<String, dynamic>>> watchHunches(String slug, String roundId) {
    return _firestore
        .collection('hunches')
        .doc(slug)
        .collection(roundId)
        .orderBy('startTimestamp')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            data['docId'] = doc.id;
            return data;
          }).toList(),
        );
  }

  /// Save a hunch score for a specific match
  Future<void> saveHunch({
    required String slug,
    required String roundId,
    required String docId,
    required int homeScore,
    required int awayScore,
  }) {
    return _firestore
        .collection('hunches')
        .doc(slug)
        .collection(roundId)
        .doc(docId)
        .update({
          'homeScore': homeScore,
          'awayScore': awayScore,
          'update': DateTime.now().millisecondsSinceEpoch.toString(),
          'saved': true,
        });
  }
}

final palpiteRepositoryProvider = Provider<PalpiteRepository>((ref) {
  return PalpiteRepository(ref.watch(firebaseFirestoreProvider));
});
