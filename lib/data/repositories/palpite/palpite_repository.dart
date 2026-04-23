import '../../../domain/models/partida.dart';
import '../../services/firestore_service.dart';
import '../../services/sofascore_api_client.dart';

/// Manages the user's hunches in `hunches/<slug>/<round>/<matchId>`.
class PalpiteRepository {
  PalpiteRepository({
    required FirestoreService firestore,
    required SofaScoreApiClient api,
  })  : _firestore = firestore,
        _api = api;

  final FirestoreService _firestore;
  final SofaScoreApiClient _api;

  /// Live stream of the user's hunches for a given round ordered by kickoff.
  Stream<List<Partida>> watchHunches({
    required String slug,
    required int round,
  }) {
    return _firestore.db
        .collection('hunches')
        .doc(slug)
        .collection(round.toString())
        .orderBy('startTimestamp')
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => Partida.fromMap(d.data())).toList());
  }

  /// Fetches matches from sofascore and writes the initial documents
  /// into `hunches/<slug>/<round>/<matchId>`. Mirrors
  /// `PalpitePage.addMatches` / `PalpiteProvider.adicionaPalpites` from
  /// the legacy code.
  Future<void> seedHunches({required String slug, required int round}) async {
    final payload = await _api.fetchRoundMatches(round);
    final matches = _extractMatches(payload);

    final collection =
        _firestore.db.collection('hunches').doc(slug).collection(round.toString());

    for (final match in matches) {
      final id = (match['id'] as num).toInt();
      final homeTeam = match['homeTeam'] as Map<String, dynamic>;
      final awayTeam = match['awayTeam'] as Map<String, dynamic>;
      final homeId = (homeTeam['id'] as num).toInt();
      final awayId = (awayTeam['id'] as num).toInt();
      final roundInfo = match['roundInfo'] as Map<String, dynamic>;

      await collection.doc(id.toString()).set({
        'id': id,
        'round': (roundInfo['round'] as num).toInt(),
        'startTimestamp': (match['startTimestamp'] as num).toInt(),
        'formatedStartDate': match['formatedStartDate']?.toString() ?? '',
        'startTime': match['startTime']?.toString() ?? '',
        'homeTeam': homeTeam['name'],
        'homeSlug': homeTeam['slug'],
        'homeLogo':
            'https://www.sofascore.com/images/team-logo/football_$homeId.png',
        'homeScore': null,
        'awayTeam': awayTeam['name'],
        'awaySlug': awayTeam['slug'],
        'awayLogo':
            'https://www.sofascore.com/images/team-logo/football_$awayId.png',
        'awayScore': null,
      });
    }
  }

  /// Persists a user's score guess for a given match.
  Future<void> updateScore({
    required String slug,
    required int round,
    required int matchId,
    required int homeScore,
    required int awayScore,
  }) {
    return _firestore.db
        .collection('hunches')
        .doc(slug)
        .collection(round.toString())
        .doc(matchId.toString())
        .update({
      'homeScore': homeScore,
      'awayScore': awayScore,
      'update': DateTime.now().millisecondsSinceEpoch.toString(),
      'saved': true,
    });
  }

  List<Map<String, dynamic>> _extractMatches(Map<String, dynamic> payload) {
    final out = <Map<String, dynamic>>[];
    final roundMatches = payload['roundMatches'];
    if (roundMatches is Map<String, dynamic>) {
      final tournaments = roundMatches['tournaments'];
      if (tournaments is List) {
        for (final t in tournaments) {
          if (t is Map<String, dynamic>) {
            final events = t['events'];
            if (events is List) {
              for (final e in events) {
                if (e is Map<String, dynamic>) out.add(e);
              }
            }
          }
        }
      }
    }
    return out;
  }
}
