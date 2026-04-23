import 'partida.dart';

/// Mirrors `src/models/aposta.ts` — a user's hunch for a specific match,
/// used in the "apostas de outros usuários" view.
class Aposta {
  const Aposta({
    required this.partida,
    required this.nickname,
    required this.slug,
    required this.update,
  });

  final Partida partida;
  final String nickname;
  final String slug;
  final String update;
}
