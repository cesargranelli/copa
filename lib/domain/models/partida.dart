/// Mirrors `src/models/partida.ts` — match/game document stored under
/// `resultados/<round>/<round>/<matchId>` and `hunches/<slug>/<round>/<matchId>`.
class Partida {
  const Partida({
    required this.id,
    required this.round,
    required this.homeTeam,
    required this.homeSlug,
    required this.homeLogo,
    required this.awayTeam,
    required this.awaySlug,
    required this.awayLogo,
    required this.formatedStartDate,
    required this.startTime,
    required this.startTimestamp,
    this.homeScore,
    this.awayScore,
    this.changeTimestamp,
    this.update,
    this.saved,
  });

  final int id;
  final int round;
  final String homeTeam;
  final String homeSlug;
  final String homeLogo;
  final String awayTeam;
  final String awaySlug;
  final String awayLogo;
  final String formatedStartDate;
  final String startTime;
  final int startTimestamp;
  final int? homeScore;
  final int? awayScore;
  final int? changeTimestamp;
  final String? update;
  final bool? saved;

  factory Partida.fromMap(Map<String, dynamic> map) => Partida(
        id: (map['id'] as num).toInt(),
        round: (map['round'] as num).toInt(),
        homeTeam: (map['homeTeam'] ?? '') as String,
        homeSlug: (map['homeSlug'] ?? '') as String,
        homeLogo: (map['homeLogo'] ?? '') as String,
        awayTeam: (map['awayTeam'] ?? '') as String,
        awaySlug: (map['awaySlug'] ?? '') as String,
        awayLogo: (map['awayLogo'] ?? '') as String,
        formatedStartDate: (map['formatedStartDate'] ?? '') as String,
        startTime: (map['startTime'] ?? '') as String,
        startTimestamp: (map['startTimestamp'] as num).toInt(),
        homeScore: _parseScore(map['homeScore']),
        awayScore: _parseScore(map['awayScore']),
        changeTimestamp: (map['changeTimestamp'] as num?)?.toInt(),
        update: map['update']?.toString(),
        saved: map['saved'] as bool?,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'round': round,
        'homeTeam': homeTeam,
        'homeSlug': homeSlug,
        'homeLogo': homeLogo,
        'awayTeam': awayTeam,
        'awaySlug': awaySlug,
        'awayLogo': awayLogo,
        'formatedStartDate': formatedStartDate,
        'startTime': startTime,
        'startTimestamp': startTimestamp,
        'homeScore': homeScore,
        'awayScore': awayScore,
        'changeTimestamp': changeTimestamp,
        'update': update,
        'saved': saved,
      };

  static int? _parseScore(Object? raw) {
    if (raw == null) return null;
    if (raw is num) return raw.toInt();
    if (raw is String) {
      if (raw.isEmpty) return null;
      return int.tryParse(raw);
    }
    return null;
  }
}
