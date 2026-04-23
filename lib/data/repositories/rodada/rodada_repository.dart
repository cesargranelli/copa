import '../../../domain/models/rodada.dart';
import '../../services/firestore_service.dart';

class RodadaRepository {
  RodadaRepository({required FirestoreService firestore})
      : _firestore = firestore;

  final FirestoreService _firestore;

  Stream<List<Rodada>> watchAll() {
    return _firestore.db
        .collection('rounds')
        .orderBy('round')
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => Rodada.fromMap(d.data())).toList());
  }

  Future<List<Rodada>> fetchAll() async {
    final snap = await _firestore.db.collection('rounds').orderBy('round').get();
    return snap.docs.map((d) => Rodada.fromMap(d.data())).toList();
  }
}
