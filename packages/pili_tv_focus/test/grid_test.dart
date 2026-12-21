import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';

/// Hosts the widget the way the app does: a [TvEnvironment] scope inside a
/// Material app, so the first frame lands focus on the first cell exactly as
/// it does on a real TV.
Widget _host(Widget child) => MaterialApp(
  home: TvEnvironment(
    child: Scaffold(
      body: Center(child: SizedBox(width: 800, height: 600, child: child)),
    ),
  ),
);

Widget _grid({
  required int count,
  ValueChanged<int>? onItemFocused,
  ValueChanged<int>? onItemActivate,
  VoidCallback? onExitLeft,
  VoidCallback? onExitRight,
  VoidCallback? onExitUp,
  FocusNode? trailingFocusNode,
  FocusNode? firstNode,
  int columns = 4,
}) => TvGrid<int>(
  items: List<int>.generate(count, (int index) => index),
  crossAxisCount: columns,
  onItemFocused: onItemFocused,
  onItemActivate: onItemActivate,
  onExitLeft: onExitLeft,
  onExitRight: onExitRight,
  onExitUp: onExitUp,
  trailingFocusNode: trailingFocusNode,
  firstNode: firstNode,
  itemBuilder: (BuildContext context, int item, int index) =>
      ColoredBox(color: Colors.black, child: Text('cell $item')),
);

void main() {
  group('TvGrid focus movement', () {
    testWidgets('first cell takes focus on the first frame', (
      WidgetTester tester,
    ) async {
      final List<int> focused = <int>[];
      await tester.pumpWidget(
        _host(_grid(count: 8, onItemFocused: focused.add)),
      );
      await tester.pumpAndSettle();
      expect(focused, <int>[0]);
    });

    testWidgets('arrow keys walk the grid by column count', (
      WidgetTester tester,
    ) async {
      final List<int> focused = <int>[];
      await tester.pumpWidget(
        _host(_grid(count: 8, onItemFocused: focused.add)),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(focused.last, 1);

      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(focused.last, 2);

      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(focused.last, 6, reason: 'down moves one full row (4 columns)');

      await _press(tester, LogicalKeyboardKey.arrowLeft);
      expect(focused.last, 5);

      await _press(tester, LogicalKeyboardKey.arrowUp);
      expect(focused.last, 1);
    });

    testWidgets('right on the last column wraps to the next row', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      final List<int> focused = <int>[];
      await tester.pumpWidget(
        _host(
          _grid(
            count: 8,
            onItemFocused: focused.add,
            onExitRight: () => exits++,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(focused.last, 3);

      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(exits, 0);
      expect(focused.last, 4, reason: 'row end wraps to the next row');

      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(focused.last, 7);

      // Only the very last item leaves the pane.
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(exits, 1);
      expect(focused.last, 7);
    });

    testWidgets('right in a partially filled last row also exits', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      final List<int> focused = <int>[];
      await tester.pumpWidget(
        _host(
          _grid(
            count: 6,
            onItemFocused: focused.add,
            onExitRight: () => exits++,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // The second row holds indices 4 and 5 only.
      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(focused.last, 4);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(focused.last, 5);

      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(exits, 1);
      expect(focused.last, 5);
    });

    testWidgets('a right exit falls back to the enclosing pane boundary', (
      WidgetTester tester,
    ) async {
      int leftExits = 0;
      int rightExits = 0;
      await tester.pumpWidget(
        _host(
          TvPaneBoundary(
            onExitLeft: () => leftExits++,
            onExitRight: () => rightExits++,
            child: _grid(count: 4),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.arrowLeft);
      expect(leftExits, 1);

      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      // The fourth press misses the last column and leaves through the pane,
      // so a page does not have to wire onExitRight to get the sidebar back.
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(rightExits, 1);
      expect(leftExits, 1);
    });

    testWidgets('left edge asks the host to leave the pane', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      await tester.pumpWidget(
        _host(_grid(count: 4, onExitLeft: () => exits++)),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.arrowLeft);
      expect(exits, 1);
    });

    testWidgets('left on the first column of any row exits the pane', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      final List<int> focused = <int>[];
      await tester.pumpWidget(
        _host(
          _grid(
            count: 8,
            onItemFocused: focused.add,
            onExitLeft: () => exits++,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Walk to index 4: the first column of the *second* row (4 columns).
      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(focused.last, 4);

      // It is a row edge, not a move into the previous row's last cell.
      await _press(tester, LogicalKeyboardKey.arrowLeft);
      expect(exits, 1);
      expect(focused.last, 4, reason: 'the exit is a hand-off, not a move');
    });

    testWidgets('a left exit from a later row uses the pane boundary', (
      WidgetTester tester,
    ) async {
      int leftExits = 0;
      final List<int> focused = <int>[];
      await tester.pumpWidget(
        _host(
          TvPaneBoundary(
            onExitLeft: () => leftExits++,
            child: _grid(count: 8, onItemFocused: focused.add),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Second and third rows both start a new band (indices 4 and 8 would
      // need count >= 12); index 4 is enough to prove row number is ignored.
      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(focused.last, 4);

      await _press(tester, LogicalKeyboardKey.arrowLeft);
      expect(leftExits, 1);
      expect(focused.last, 4);
    });

    testWidgets('left inside a row still moves to the previous cell', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      final List<int> focused = <int>[];
      await tester.pumpWidget(
        _host(
          _grid(
            count: 8,
            onItemFocused: focused.add,
            onExitLeft: () => exits++,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Reach index 6 (third column, second row), not a row edge.
      await _press(tester, LogicalKeyboardKey.arrowDown);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(focused.last, 6);

      await _press(tester, LogicalKeyboardKey.arrowLeft);
      expect(focused.last, 5, reason: 'a mid-row left stays inside the row');
      expect(exits, 0, reason: 'no exit hand-off from inside a row');
    });

    testWidgets('up from the first row exits upward', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      await tester.pumpWidget(_host(_grid(count: 8, onExitUp: () => exits++)));
      await tester.pumpAndSettle();

      // Second cell of the first row: up is still a row exit, not a move.
      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowUp);
      expect(exits, 1);
    });

    testWidgets('down from the last row hands focus to the trailing control', (
      WidgetTester tester,
    ) async {
      final FocusNode trailing = FocusNode(debugLabel: 'trailing');
      addTearDown(trailing.dispose);

      await tester.pumpWidget(
        _host(
          Column(
            children: <Widget>[
              Expanded(child: _grid(count: 2, trailingFocusNode: trailing)),
              Focus(focusNode: trailing, child: const Text('load more')),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(trailing.hasFocus, isTrue);
    });
  });

  group('TvGrid data changes', () {
    testWidgets('a shorter list migrates focus to the new last cell', (
      WidgetTester tester,
    ) async {
      final List<int> focused = <int>[];
      Widget build(int count) =>
          _host(_grid(count: count, onItemFocused: focused.add));

      await tester.pumpWidget(build(8));
      await tester.pumpAndSettle();

      // Walk to the last cell (index 7).
      await _press(tester, LogicalKeyboardKey.arrowDown);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(focused.last, 7);

      // The feed refreshes with three items: the focused index no longer
      // exists, so focus must not be left on a disposed cell.
      await tester.pumpWidget(build(3));
      await tester.pumpAndSettle();
      expect(focused.last, 2);
    });

    testWidgets('an empty list survives losing focus', (
      WidgetTester tester,
    ) async {
      Widget build(int count) => _host(_grid(count: count));

      await tester.pumpWidget(build(4));
      await tester.pumpAndSettle();

      await tester.pumpWidget(build(0));
      await tester.pumpAndSettle();

      // No exception, no focus request on a missing index.
      expect(tester.takeException(), isNull);
    });
  });

  group('TvGrid caller-owned first node', () {
    testWidgets('uses and does not dispose the caller node', (
      WidgetTester tester,
    ) async {
      final FocusNode external = FocusNode(debugLabel: 'external-first');
      addTearDown(external.dispose);
      final List<int> focused = <int>[];

      await tester.pumpWidget(
        _host(_grid(count: 4, firstNode: external, onItemFocused: focused.add)),
      );
      await tester.pumpAndSettle();
      expect(focused, <int>[0]);
      expect(external.hasFocus, isTrue);

      // The caller still owns the node: unmounting the grid must not leave a
      // disposed node in the caller's hands (addTearDown would throw).
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });

  group('TvGrid activation', () {
    testWidgets('confirm activates the focused cell', (
      WidgetTester tester,
    ) async {
      final List<int> activated = <int>[];
      await tester.pumpWidget(
        _host(_grid(count: 4, onItemActivate: activated.add)),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.arrowRight);
      await _press(tester, LogicalKeyboardKey.enter);
      expect(activated, <int>[1]);

      await _press(tester, LogicalKeyboardKey.select);
      expect(activated, <int>[1, 1]);
    });
  });
}

/// Sends one full press (down + up) and lets the grid's scroll/focus future
/// settle, since [TvGrid] defers the focus request to the end of the frame.
Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}
