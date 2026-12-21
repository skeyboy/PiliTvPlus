import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';

/// The app's outermost focus layer: [TvEnvironment] owns the scope,
/// [TvNavigation] turns unhandled D-pad presses into geometry-based moves.
Widget _host(Widget child, {VoidCallback? onExitLeft}) {
  final Widget body = TvNavigation(child: child);
  return MaterialApp(
    home: TvEnvironment(
      child: Scaffold(
        body: Center(
          child: SizedBox(
            width: 800,
            height: 600,
            child: onExitLeft == null
                ? body
                : TvPaneBoundary(onExitLeft: onExitLeft, child: body),
          ),
        ),
      ),
    ),
  );
}

Widget _label(String text, List<String> focused) => TvFocusable(
  onFocusChanged: (bool isFocused) {
    if (isFocused) focused.add(text);
  },
  child: SizedBox(width: 200, height: 80, child: Text(text)),
);

void main() {
  group('TvNavigation geometry', () {
    testWidgets('down walks a column, and stops at the last item', (
      WidgetTester tester,
    ) async {
      final List<String> focused = <String>[];
      await tester.pumpWidget(
        _host(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              _label('a', focused),
              _label('b', focused),
              _label('c', focused),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(focused, <String>['a']);

      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(focused.last, 'b');

      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(focused.last, 'c');

      // Nothing below: the press is still consumed, focus does not wrap.
      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(focused.last, 'c');

      await _press(tester, LogicalKeyboardKey.arrowUp);
      expect(focused.last, 'b');
    });

    testWidgets('right picks the node that matches the current row', (
      WidgetTester tester,
    ) async {
      final List<String> focused = <String>[];
      await tester.pumpWidget(
        _host(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[_label('a', focused), _label('c', focused)],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[_label('b', focused), _label('d', focused)],
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(focused, <String>['a']);

      // 'b' shares a's row; 'd' is diagonal. The banded pick is 'b'.
      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(focused.last, 'b');

      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(focused.last, 'd');
    });

    testWidgets('a miss on the left edge hands control to the pane boundary', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      final List<String> focused = <String>[];
      await tester.pumpWidget(
        _host(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[_label('a', focused), _label('b', focused)],
          ),
          onExitLeft: () => exits++,
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.arrowLeft);
      expect(exits, 1, reason: 'the sidebar owns the column to the left');
      expect(focused.last, 'a', reason: 'leaving the pane does not move focus');
    });

    testWidgets('a miss on the right edge is consumed, not forwarded', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      final List<String> focused = <String>[];
      await tester.pumpWidget(
        _host(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[_label('a', focused), _label('b', focused)],
          ),
          onExitLeft: () => exits++,
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.arrowRight);
      expect(exits, 0);
      expect(focused.last, 'a');
    });
  });

  group('TvNavigation confirm and back', () {
    testWidgets('confirm reaches the focused widget exactly once', (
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

      await _press(tester, LogicalKeyboardKey.select);
      expect(activations, 1);
    });

    testWidgets('back is routed to the back scope, not to focus', (
      WidgetTester tester,
    ) async {
      int backs = 0;
      // Same nesting as the app: the dispatcher sits above MaterialApp so its
      // observer runs before the framework's root-route fallback.
      await tester.pumpWidget(
        TvBackDispatcher(
          child: MaterialApp(
            home: TvEnvironment(
              child: TvBackScope(
                onBack: () {
                  backs++;
                  return true;
                },
                child: Scaffold(
                  body: Center(
                    child: TvNavigation(
                      child: TvFocusable(
                        child: const SizedBox(
                          width: 200,
                          height: 80,
                          child: Text('a'),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.escape);
      expect(backs, 1);
    });

    testWidgets('root back is swallowed until pressed twice in the window', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      int hints = 0;
      await tester.pumpWidget(
        TvBackDispatcher(
          onExitRequest: () => exits++,
          onFirstBack: () => hints++,
          child: _host(
            TvFocusable(
              child: const SizedBox(
                width: 200,
                height: 80,
                child: Text('root'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.escape);
      expect(exits, 0, reason: 'one stray Back must not open the exit dialog');
      expect(hints, 1);

      await _press(tester, LogicalKeyboardKey.escape);
      expect(exits, 1);
      expect(hints, 1);
    });

    testWidgets('one physical Back is not counted twice on Android', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      int hints = 0;
      await tester.pumpWidget(
        TvBackDispatcher(
          onExitRequest: () => exits++,
          onFirstBack: () => hints++,
          child: _host(
            TvFocusable(
              child: const SizedBox(
                width: 200,
                height: 80,
                child: Text('root'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.escape);
      // Android reports the same press again as a system pop route.
      await WidgetsBinding.instance.handlePopRoute();
      expect(hints, 1);
      expect(
        exits,
        0,
        reason: 'the system fallback duplicates the key event, not a new press',
      );
    });

    testWidgets('back presses outside the window do not exit', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      int hints = 0;
      await tester.pumpWidget(
        TvBackDispatcher(
          onExitRequest: () => exits++,
          onFirstBack: () => hints++,
          doubleBackWindow: Duration.zero,
          child: _host(
            TvFocusable(
              child: const SizedBox(
                width: 200,
                height: 80,
                child: Text('root'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.escape);
      await _press(tester, LogicalKeyboardKey.escape);
      expect(hints, 2);
      expect(exits, 0);
    });

    testWidgets('a scoped Back counts as the first of the two presses', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      int scoped = 0;
      bool consumedOnce = false;
      // Mirrors the home feed: the first Back takes focus back to the tab rail
      // and is consumed; the next one reaches the root.
      await tester.pumpWidget(
        TvBackDispatcher(
          onExitRequest: () => exits++,
          child: MaterialApp(
            home: TvEnvironment(
              child: TvBackScope(
                onBack: () {
                  if (consumedOnce) return false;
                  consumedOnce = true;
                  scoped++;
                  return true;
                },
                child: Scaffold(
                  body: Center(
                    child: TvNavigation(
                      child: TvFocusable(
                        child: const SizedBox(
                          width: 200,
                          height: 80,
                          child: Text('feed'),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _press(tester, LogicalKeyboardKey.escape);
      expect(scoped, 1);
      expect(exits, 0);

      await _press(tester, LogicalKeyboardKey.escape);
      expect(exits, 1, reason: 'the scoped Back is step one of the double');
    });

    testWidgets('a page pop breaks the double-Back sequence', (
      WidgetTester tester,
    ) async {
      int exits = 0;
      int hints = 0;
      await tester.pumpWidget(
        TvBackDispatcher(
          onExitRequest: () => exits++,
          onFirstBack: () => hints++,
          child: MaterialApp(
            home: Builder(
              builder: (BuildContext context) => Scaffold(
                body: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      ElevatedButton(
                        onPressed: () => TvBackDispatcher.dispatch(context),
                        child: const Text('back'),
                      ),
                      ElevatedButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => Scaffold(
                              body: Center(
                                child: Builder(
                                  builder: (BuildContext pushedContext) =>
                                      ElevatedButton(
                                        onPressed: () =>
                                            TvBackDispatcher.dispatch(
                                              pushedContext,
                                            ),
                                        child: const Text('back on pushed'),
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        child: const Text('push'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('back'));
      await tester.pumpAndSettle();
      expect(hints, 1);
      expect(exits, 0);

      await tester.tap(find.text('push'));
      await tester.pumpAndSettle();
      expect(find.text('back on pushed'), findsOneWidget);

      await tester.tap(find.text('back on pushed'));
      await tester.pumpAndSettle();
      expect(
        find.text('back on pushed'),
        findsNothing,
        reason: 'page pop, not exit',
      );
      expect(exits, 0);

      await tester.tap(find.text('back'));
      await tester.pumpAndSettle();
      expect(hints, 2, reason: 'the previous Back was navigation');
      expect(exits, 0);
    });
  });
}

/// Sends one full press (down + up) and settles any focus change it caused.
Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}
