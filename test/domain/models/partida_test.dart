import 'package:copa/domain/models/partida.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Partida.fromMap', () {
    test('parses all fields', () {
      final p = Partida.fromMap({
        'id': 1,
        'round': 1,
        'homeTeam': 'Brasil',
        'homeSlug': 'brasil',
        'homeLogo': 'logoA',
        'awayTeam': 'Argentina',
        'awaySlug': 'argentina',
        'awayLogo': 'logoB',
        'formatedStartDate': '2026-06-18',
        'startTime': '15:00',
        'startTimestamp': 1234,
        'homeScore': 2,
        'awayScore': 1,
      });
      expect(p.id, 1);
      expect(p.homeTeam, 'Brasil');
      expect(p.homeScore, 2);
      expect(p.awayScore, 1);
    });

    test('handles null scores', () {
      final p = Partida.fromMap({
        'id': 1,
        'round': 1,
        'homeTeam': 'Brasil',
        'homeSlug': 'brasil',
        'homeLogo': 'logoA',
        'awayTeam': 'Argentina',
        'awaySlug': 'argentina',
        'awayLogo': 'logoB',
        'formatedStartDate': '2026-06-18',
        'startTime': '15:00',
        'startTimestamp': 1234,
        'homeScore': null,
        'awayScore': null,
      });
      expect(p.homeScore, isNull);
      expect(p.awayScore, isNull);
    });

    test('parses string scores', () {
      final p = Partida.fromMap({
        'id': 1,
        'round': 1,
        'homeTeam': 'Brasil',
        'homeSlug': 'brasil',
        'homeLogo': 'logoA',
        'awayTeam': 'Argentina',
        'awaySlug': 'argentina',
        'awayLogo': 'logoB',
        'formatedStartDate': '2026-06-18',
        'startTime': '15:00',
        'startTimestamp': 1234,
        'homeScore': '3',
        'awayScore': '0',
      });
      expect(p.homeScore, 3);
      expect(p.awayScore, 0);
    });
  });
}
