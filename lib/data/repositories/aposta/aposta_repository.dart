import '../../../domain/models/aposta.dart';
import '../../../domain/models/app_user.dart';
import '../../../domain/models/partida.dart';
import '../../services/firestore_service.dart';

/// Retrieves other users' hunches for a given match, to display in the
/// "apostas" screen.
class ApostaRepository {
  ApostaRepository({required FirestoreService firestore})
      : _firestore = firestore;

  final FirestoreService _firestore;

  Future<List<Aposta>> fetchApostasForMatch(Partida jogo) async {
    final usersSnap = await _firestore.db.collection('users').get();
    final users = usersSnap.docs
        .map((d) => AppUser.fromMap(d.data()))
        .toList();

    final apostas = <Aposta>[];
    for (final user in users) {
      final snap = await _firestore.db
          .collection('hunches')
          .doc(user.slug)
          .collection(jogo.round.toString())
          .doc(jogo.id.toString())
          .get();
      final data = snap.data();
      if (data == null) continue;
      if (data['homeScore'] == null || data['awayScore'] == null) continue;
      apostas.add(
        Aposta(
          partida: Partida.fromMap(data),
          nickname: user.nickname,
          slug: user.slug,
          update: _formatUpdate(data['update']),
        ),
      );
    }
    return apostas;
  }

  String _formatUpdate(Object? raw) {
    if (raw == null) return '';
    final ts = int.tryParse(raw.toString());
    if (ts == null) return raw.toString();
    final dt = DateTime.fromMillisecondsSinceEpoch(ts);
    return dt.toLocal().toString();
  }
}
