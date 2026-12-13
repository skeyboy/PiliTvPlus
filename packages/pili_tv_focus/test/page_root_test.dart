import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';

/// The app shell owns one [TvEnvironment]; a root route is pushed outside it
/// and brings [TvPageRoot] along.
Widget _host({required Widget page, Widget? under}) => MaterialApp(
  home: TvEnvironment(
    child: Stack(
      fit: StackFit.expand,
      children: <Widget>[
        if (under != null) under,
        TvPageRoot(child: page),
      ],
    ),
  ),
);

Widget _label(String text, List<String> focused) => TvFocusable(
  onFocusChanged: (bool isFocused) {
    if (isFocused) focused.add(text);
  },
  child: SizedBox(width: 200, height: 80, child: Text(text)),
);

/// Sends one full press (down + up) and settles any focus change it caused.
Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}

void main() {
  group('TvPageRoot', () {
    testWidgets('takes the first target without anyone asking it to', (
      WidgetTester tester,
    ) async {
      final List<String> focused = <String>[];
      await tester.pumpWidget(
        _host(
          page: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[_label('a', focused), _label('b', focused)],
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(focused, <String>['a']);
    });

    testWidgets('moves inside the page, never onto the page it covers', (
      WidgetTester tester,
    ) async {
      final List<String> focused = <String>[];
      await tester.pumpWidget(
        _host(
          // A shell node still mounted below the route, straight down from the
          // page's own target: geometry alone would pick it.
          under: Align(
            alignment: Alignment.bottomCenter,
            child: _label('shell', focused),
          ),
          page: Align(
            alignment: Alignment.topCenter,
            child: _label('page', focused),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(focused, <String>['page']);

      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(focused, isNot(contains('shell')));
      expect(focused, <String>['page']);
    });
  });
}
