import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';

Widget _host(Widget child) => MaterialApp(
  home: TvEnvironment(
    child: Scaffold(body: Center(child: child)),
  ),
);

void main() {
  group('TvFocusable confirm semantics', () {
    testWidgets('a press activates once, and a repeat does not re-fire', (
      WidgetTester tester,
    ) async {
      int activations = 0;
      await tester.pumpWidget(
        _host(
          TvFocusable(
            onActivate: () => activations++,
            child: const SizedBox(width: 200, height: 80, child: Text('a')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // One physical press: down then up.
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pump();
      expect(activations, 1);

      // Holding the key: the OS repeats the down event, the widget must not
      // treat each repeat as a new press (that is how a long OK lands two
      // activations and a double navigation).
      await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
      await tester.pump();
      expect(activations, 2);

      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.select);
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.select);
      await tester.pump();
      expect(activations, 2, reason: 'repeats are swallowed while held');

      await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
      await tester.pump();

      // Released and pressed again: a new activation.
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pump();
      expect(activations, 3);
    });

    testWidgets('every confirm key the remote can send activates', (
      WidgetTester tester,
    ) async {
      // D-pad center, keyboard Enter, numpad Enter and Space are all "OK" on
      // the range of remotes a TV box sees.
      const List<LogicalKeyboardKey> keys = <LogicalKeyboardKey>[
        LogicalKeyboardKey.select,
        LogicalKeyboardKey.enter,
        LogicalKeyboardKey.numpadEnter,
        LogicalKeyboardKey.space,
        LogicalKeyboardKey.gameButtonA,
      ];

      int activations = 0;
      await tester.pumpWidget(
        _host(
          TvFocusable(
            onActivate: () => activations++,
            child: const SizedBox(width: 200, height: 80, child: Text('a')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      for (final LogicalKeyboardKey key in keys) {
        await tester.sendKeyEvent(key);
        await tester.pump();
      }
      expect(activations, keys.length);
    });

    testWidgets('direction keys are left for the navigation layer', (
      WidgetTester tester,
    ) async {
      int activations = 0;
      await tester.pumpWidget(
        _host(
          TvFocusable(
            onActivate: () => activations++,
            child: const SizedBox(width: 200, height: 80, child: Text('a')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      for (final LogicalKeyboardKey key in <LogicalKeyboardKey>[
        LogicalKeyboardKey.arrowUp,
        LogicalKeyboardKey.arrowDown,
        LogicalKeyboardKey.arrowLeft,
        LogicalKeyboardKey.arrowRight,
      ]) {
        await tester.sendKeyEvent(key);
        await tester.pump();
      }
      expect(activations, 0);
    });
  });

  group('TvFocusable focus reporting', () {
    testWidgets('reports gain and loss, and only the focused node activates', (
      WidgetTester tester,
    ) async {
      final List<String> events = <String>[];
      final List<String> activated = <String>[];
      final FocusNode a = FocusNode(debugLabel: 'a');
      final FocusNode b = FocusNode(debugLabel: 'b');
      addTearDown(a.dispose);
      addTearDown(b.dispose);

      Widget item(String label, FocusNode node) => TvFocusable(
        focusNode: node,
        onActivate: () => activated.add(label),
        onFocusChanged: (bool focused) =>
            events.add('$label:${focused ? 'in' : 'out'}'),
        child: SizedBox(width: 200, height: 80, child: Text(label)),
      );

      await tester.pumpWidget(
        _host(Column(children: <Widget>[item('a', a), item('b', b)])),
      );
      await tester.pumpAndSettle();
      expect(events, <String>['a:in']);

      b.requestFocus();
      await tester.pumpAndSettle();
      expect(events, <String>['a:in', 'a:out', 'b:in']);

      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pump();
      expect(activated, <String>['b']);
    });

    testWidgets('an external FocusNode is not disposed by the widget', (
      WidgetTester tester,
    ) async {
      final FocusNode node = FocusNode(debugLabel: 'shared');
      addTearDown(node.dispose);

      await tester.pumpWidget(
        _host(
          TvFocusable(
            focusNode: node,
            child: const SizedBox(width: 200, height: 80, child: Text('a')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Replacing the subtree must leave the caller-owned node usable: the
      // grid and the rails keep their nodes across data changes.
      await tester.pumpWidget(_host(const SizedBox.shrink()));
      await tester.pumpAndSettle();
      expect(node.hasFocus, isFalse);
      node.requestFocus();
      expect(() => node.requestFocus(), returnsNormally);
    });
  });
}
