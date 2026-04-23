import '../../../domain/models/campeonato_entry.dart';
import '../../services/firestore_service.dart';

class CampeonatoRepository {
  CampeonatoRepository({required FirestoreService firestore})
      : _firestore = firestore;

  final FirestoreService _firestore;

  Stream<List<CampeonatoEntry>> watchRanking() {
    return _firestore.db
        .collection('campeonato')
        .orderBy('total', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => CampeonatoEntry.fromMap(d.data()))
            .toList());
  }
}
