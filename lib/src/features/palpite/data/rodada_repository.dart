import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../authentication/data/user_repository.dart';
import '../domain/rodada.dart';

class RodadaRepository {
  RodadaRepository(this._firestore);
  final FirebaseFirestore _firestore;

  Stream<List<Rodada>> watchRodadas() {
    return _firestore
        .collection('rounds')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Rodada.fromJson(doc.data())).toList(),
        );
  }
}

final rodadaRepositoryProvider = Provider<RodadaRepository>((ref) {
  return RodadaRepository(ref.watch(firebaseFirestoreProvider));
});

final rodadasStreamProvider = StreamProvider.autoDispose<List<Rodada>>((ref) {
  return ref.watch(rodadaRepositoryProvider).watchRodadas();
});
