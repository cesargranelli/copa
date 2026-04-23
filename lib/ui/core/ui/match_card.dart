import 'package:flutter/material.dart';

import '../../../domain/models/partida.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.partida,
    this.onTap,
    this.trailing,
  });

  final Partida partida;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text(
                '${partida.formatedStartDate} ${partida.startTime}',
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: _teamColumn(
                      partida.homeLogo,
                      partida.homeTeam,
                    ),
                  ),
                  SizedBox(
                    width: 80,
                    child: Text(
                      _score(partida.homeScore, partida.awayScore),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(
                    child: _teamColumn(
                      partida.awayLogo,
                      partida.awayTeam,
                    ),
                  ),
                ],
              ),
              if (trailing != null) ...[
                const SizedBox(height: 8),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _score(int? home, int? away) {
    final h = home?.toString() ?? '-';
    final a = away?.toString() ?? '-';
    return '$h X $a';
  }

  Widget _teamColumn(String logoUrl, String team) {
    return Column(
      children: [
        SizedBox(
          height: 40,
          child: Image.network(
            logoUrl,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.sports_soccer, size: 32),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          team,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
