/// Mirrors `src/models/user.ts` from the legacy Ionic app.
class AppUser {
  const AppUser({
    required this.uid,
    required this.email,
    required this.name,
    required this.nickname,
    required this.slug,
    this.foto,
    this.position,
    this.total,
    this.round,
  });

  final String uid;
  final String email;
  final String name;
  final String nickname;
  final String slug;
  final String? foto;
  final int? position;
  final int? total;
  final int? round;

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: (map['uid'] ?? '') as String,
      email: (map['email'] ?? '') as String,
      name: (map['name'] ?? '') as String,
      nickname: (map['nickname'] ?? '') as String,
      slug: (map['slug'] ?? '') as String,
      foto: map['foto'] as String?,
      position: (map['position'] as num?)?.toInt(),
      total: (map['total'] as num?)?.toInt(),
      round: (map['round'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'email': email,
        'name': name,
        'nickname': nickname,
        'slug': slug,
        'foto': foto,
        'position': position,
        'total': total,
        'round': round,
      };

  AppUser copyWith({
    String? uid,
    String? email,
    String? name,
    String? nickname,
    String? slug,
    String? foto,
    int? position,
    int? total,
    int? round,
  }) =>
      AppUser(
        uid: uid ?? this.uid,
        email: email ?? this.email,
        name: name ?? this.name,
        nickname: nickname ?? this.nickname,
        slug: slug ?? this.slug,
        foto: foto ?? this.foto,
        position: position ?? this.position,
        total: total ?? this.total,
        round: round ?? this.round,
      );
}
