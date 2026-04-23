import '../../../domain/models/partida.dart';
import '../../services/firestore_service.dart';
import '../../services/sofascore_api_client.dart';

/// Manages the official results stored under
/// `resultados/<round>/<round>/<matchId>`.
class ResultadoRepository {
  ResultadoRepository({
    required FirestoreService firestore,
    required SofaScoreApiClient api,
  })  : _firestore = firestore,
        _api = api;

  final FirestoreService _firestore;
  final SofaScoreApiClient _api;

  Stream<List<Partida>> watchResultsByRound(int round) {
    return _firestore.db
        .collection('resultados')
        .doc(round.toString())
        .collection(round.toString())
        .orderBy('startTimestamp')
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => Partida.fromMap(d.data())).toList());
  }

  Future<void> seedOrUpdate(int round) async {
    final payload = await _api.fetchRoundMatches(round);
    final matches = _extractMatches(payload);
    final collection = _firestore.db
        .collection('resultados')
        .doc(round.toString())
        .collection(round.toString());

    final existingSnap = await collection.get();
    final existing = {
      for (final d in existingSnap.docs) d.id: d.data(),
    };

    for (final match in matches) {
      final id = (match['id'] as num).toInt();
      final homeTeam = match['homeTeam'] as Map<String, dynamic>;
      final awayTeam = match['awayTeam'] as Map<String, dynamic>;
      final roundInfo = match['roundInfo'] as Map<String, dynamic>;
      final changes = match['changes'];
      final changeTimestamp = changes is Map<String, dynamic>
          ? (changes['changeTimestamp'] as num?)?.toInt()
          : null;
      final homeScore = _scoreFrom(match['homeScore']);
      final awayScore = _scoreFrom(match['awayScore']);

      if (!existing.containsKey(id.toString())) {
        final homeId = (homeTeam['id'] as num).toInt();
        final awayId = (awayTeam['id'] as num).toInt();
        await collection.doc(id.toString()).set({
          'id': id,
          'round': (roundInfo['round'] as num).toInt(),
          'awayTeam': awayTeam['name'],
          'awaySlug': awayTeam['slug'],
          'awayLogo':
              'https://www.sofascore.com/images/team-logo/football_$awayId.png',
          'awayScore': awayScore,
          'homeTeam': homeTeam['name'],
          'homeSlug': homeTeam['slug'],
          'homeLogo':
              'https://www.sofascore.com/images/team-logo/football_$homeId.png',
          'homeScore': homeScore,
          'formatedStartDate': match['formatedStartDate']?.toString() ?? '',
          'startTime': match['startTime']?.toString() ?? '',
          'startTimestamp': (match['startTimestamp'] as num).toInt(),
          'changeTimestamp': changeTimestamp,
        });
      } else {
        final prev = existing[id.toString()]!;
        final prevChange = (prev['changeTimestamp'] as num?)?.toInt();
        if (prevChange != changeTimestamp) {
          await collection.doc(id.toString()).update({
            'homeScore': homeScore,
            'awayScore': awayScore,
            'changeTimestamp': changeTimestamp,
          });
        }
      }
    }
  }

  int? _scoreFrom(Object? raw) {
    if (raw is Map<String, dynamic>) {
      final current = raw['current'];
      if (current is num) return current.toInt();
    }
    return null;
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
