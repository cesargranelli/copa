/// Entry in the `campeonato` collection — user's aggregated score.
class CampeonatoEntry {
  const CampeonatoEntry({
    required this.uid,
    required this.slug,
    required this.nick,
    required this.rodada,
    required this.total,
  });

  final String uid;
  final String slug;
  final String nick;
  final int rodada;
  final int total;

  factory CampeonatoEntry.fromMap(Map<String, dynamic> map) => CampeonatoEntry(
        uid: (map['uid'] ?? '') as String,
        slug: (map['slug'] ?? '') as String,
        nick: (map['nick'] ?? '') as String,
        rodada: (map['rodada'] as num?)?.toInt() ?? 0,
        total: (map['total'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'slug': slug,
        'nick': nick,
        'rodada': rodada,
        'total': total,
      };
}
