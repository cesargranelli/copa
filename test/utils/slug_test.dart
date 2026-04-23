import 'package:copa/utils/slug.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('slugify', () {
    test('lowercases and replaces spaces with dashes', () {
      expect(slugify('Pira raras'), 'pira-raras');
    });

    test('trims whitespace', () {
      expect(slugify('  Copa 2026 '), 'copa-2026');
    });

    test('keeps already-lower input intact', () {
      expect(slugify('copa'), 'copa');
    });
  });
}
