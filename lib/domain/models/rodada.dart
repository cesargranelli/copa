/// Mirrors `src/models/rodada.ts`.
class Rodada {
  const Rodada({
    required this.round,
    required this.name,
    required this.closed,
    required this.next,
    required this.prev,
    this.status,
  });

  final int round;
  final String name;
  final String closed;
  final String next;
  final String prev;
  final String? status;

  factory Rodada.fromMap(Map<String, dynamic> map) => Rodada(
        round: (map['round'] as num).toInt(),
        name: (map['name'] ?? '') as String,
        closed: (map['closed'] ?? '') as String,
        next: (map['next'] ?? '') as String,
        prev: (map['prev'] ?? '') as String,
        status: map['status'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'round': round,
        'name': name,
        'closed': closed,
        'next': next,
        'prev': prev,
        'status': status,
      };
}
