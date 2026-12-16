import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_home/src/last_row.dart' show isInLastRow;

void main() {
  group('isInLastRow - 4 columns (compact)', () {
    const int columns = 4;

    test('first cell of the last row prefetches (the previous -3 bug)', () {
      expect(isInLastRow(16, 20, columns), isTrue);
    });

    test('every cell in the last row prefetches, regardless of arrival path',
        () {
      for (final int index in <int>[16, 17, 18, 19]) {
        expect(isInLastRow(index, 20, columns), isTrue);
      }
    });

    test('rows above the last one do not prefetch', () {
      for (final int index in <int>[0, 11, 12, 15]) {
        expect(isInLastRow(index, 20, columns), isFalse);
      }
    });

    test('partial last row is detected by row, not by item distance', () {
      expect(isInLastRow(19, 22, columns), isFalse);
      expect(isInLastRow(20, 22, columns), isTrue);
      expect(isInLastRow(21, 22, columns), isTrue);
    });
  });

  group('isInLastRow - 3 columns (relaxed)', () {
    const int columns = 3;

    test('first cell of the last row prefetches', () {
      expect(isInLastRow(18, 20, columns), isTrue);
    });

    test('every cell in the last row prefetches', () {
      for (final int index in <int>[18, 19]) {
        expect(isInLastRow(index, 20, columns), isTrue);
      }
    });

    test('rows above the last one do not prefetch', () {
      for (final int index in <int>[14, 15, 16, 17]) {
        expect(isInLastRow(index, 20, columns), isFalse);
      }
    });
  });

  test('single partial row counts as the last row', () {
    expect(isInLastRow(0, 3, 4), isTrue);
    expect(isInLastRow(1, 3, 4), isTrue);
  });

  test('guards invalid indices, empty feeds and invalid column counts', () {
    expect(isInLastRow(-1, 20, 4), isFalse);
    expect(isInLastRow(0, 0, 4), isFalse);
    expect(isInLastRow(0, 20, 0), isFalse);
  });
}
