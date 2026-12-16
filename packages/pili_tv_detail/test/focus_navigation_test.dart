import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_detail/src/focus_navigation.dart';

void main() {
  group('exitsTabPaneUp', () {
    late FocusNode firstRow;
    late FocusNode secondRow;

    setUp(() {
      firstRow = FocusNode(debugLabel: 'first');
      secondRow = FocusNode(debugLabel: 'second');
    });

    tearDown(() {
      firstRow.dispose();
      secondRow.dispose();
    });

    test('Up on the first row hands focus back to the rail', () {
      expect(
        exitsTabPaneUp(
          key: LogicalKeyboardKey.arrowUp,
          primary: firstRow,
          firstRow: firstRow,
        ),
        isTrue,
      );
    });

    test('Up on a deeper row stays in the list', () {
      expect(
        exitsTabPaneUp(
          key: LogicalKeyboardKey.arrowUp,
          primary: secondRow,
          firstRow: firstRow,
        ),
        isFalse,
      );
    });

    test('other directions are ignored', () {
      for (final LogicalKeyboardKey key in <LogicalKeyboardKey>[
        LogicalKeyboardKey.arrowDown,
        LogicalKeyboardKey.arrowLeft,
        LogicalKeyboardKey.arrowRight,
      ]) {
        expect(
          exitsTabPaneUp(key: key, primary: firstRow, firstRow: firstRow),
          isFalse,
        );
      }
    });

    test('no primary focus is ignored', () {
      expect(
        exitsTabPaneUp(
          key: LogicalKeyboardKey.arrowUp,
          primary: null,
          firstRow: firstRow,
        ),
        isFalse,
      );
    });
  });

  group('escapesSheet', () {
    late FocusNode topRow;
    late FocusNode middleRow;

    setUp(() {
      topRow = FocusNode(debugLabel: 'top');
      middleRow = FocusNode(debugLabel: 'middle');
    });

    tearDown(() {
      topRow.dispose();
      middleRow.dispose();
    });

    test('Right always escapes the single-column sheet', () {
      expect(
        escapesSheet(
          key: LogicalKeyboardKey.arrowRight,
          primary: middleRow,
          topRow: topRow,
        ),
        isTrue,
      );
    });

    test('Up escapes only from the top row', () {
      expect(
        escapesSheet(
          key: LogicalKeyboardKey.arrowUp,
          primary: topRow,
          topRow: topRow,
        ),
        isTrue,
      );
      expect(
        escapesSheet(
          key: LogicalKeyboardKey.arrowUp,
          primary: middleRow,
          topRow: topRow,
        ),
        isFalse,
      );
    });

    test('Down and Left are left to the sheet and its Back handler', () {
      for (final LogicalKeyboardKey key in <LogicalKeyboardKey>[
        LogicalKeyboardKey.arrowDown,
        LogicalKeyboardKey.arrowLeft,
      ]) {
        expect(
          escapesSheet(key: key, primary: topRow, topRow: topRow),
          isFalse,
        );
      }
    });
  });
}
