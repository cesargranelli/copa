import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../authentication/data/user_repository.dart';

class ResultadoRepository {
  ResultadoRepository(this._firestore);
  final FirebaseFirestore _firestore;

  /// Watch match results for a given round
  Stream<List<Map<String, dynamic>>> watchResultados(String roundId) {
    return _firestore
        .collection('resultados')
        .doc(roundId)
        .collection(roundId)
        .orderBy('startTimestamp', descending: false)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            data['docId'] = doc.id;
            return data;
          }).toList(),
        );
  }

  /// Watch all users' bets for a specific match
  Stream<List<Map<String, dynamic>>> watchApostas(int matchId, int round) {
    // We need to get all users and then their hunches for this match
    return _firestore.collection('users').snapshots().asyncMap((
      usersSnapshot,
    ) async {
      final apostas = <Map<String, dynamic>>[];
      for (final userDoc in usersSnapshot.docs) {
        final userData = userDoc.data();
        final slug = userData['slug'] as String? ?? '';
        if (slug.isEmpty) continue;

        final hunchDoc = await _firestore
            .collection('hunches')
            .doc(slug)
            .collection(round.toString())
            .doc(matchId.toString())
            .get();

        if (hunchDoc.exists && hunchDoc.data() != null) {
          final hunchData = Map<String, dynamic>.from(hunchDoc.data()!);
          hunchData['nickname'] = userData['nickname'] ?? '';
          if (hunchData['update'] != null) {
            try {
              final timestamp = int.parse(hunchData['update'].toString());
              hunchData['updateFormatted'] =
                  DateTime.fromMillisecondsSinceEpoch(timestamp).toString();
            } catch (_) {
              hunchData['updateFormatted'] = '';
            }
          }
          apostas.add(hunchData);
        }
      }
      return apostas;
    });
  }
}

final resultadoRepositoryProvider = Provider<ResultadoRepository>((ref) {
  return ResultadoRepository(ref.watch(firebaseFirestoreProvider));
});
