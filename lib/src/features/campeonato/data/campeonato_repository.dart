import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CampeonatoRepository {
  CampeonatoRepository(this._firestore);
  final FirebaseFirestore _firestore;

  Stream<List<Map<String, dynamic>>> watchRanking() {
    return _firestore
        .collection('campeonato')
        .orderBy('total', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) {
              final data = doc.data();
              data['id'] = doc.id;
              return data;
            }).toList());
  }
}

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final campeonatoRepositoryProvider = Provider<CampeonatoRepository>((ref) {
  return CampeonatoRepository(ref.watch(firestoreProvider));
});

final rankingStreamProvider = StreamProvider.autoDispose<List<Map<String, dynamic>>>((ref) {
  return ref.watch(campeonatoRepositoryProvider).watchRanking();
});
