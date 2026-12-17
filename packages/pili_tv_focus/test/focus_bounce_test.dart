import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';

/// The same numbers [TvGrid] uses: settle at 1.06, peak at 1.12.
double _scaleAt(double t) =>
    focusBounceScale(t, restScale: 1.0, peakScale: 1.12, settleScale: 1.06);

double _transformScaleOf(WidgetTester tester, int index) {
  final Transform transform = tester.widget<Transform>(
    find
        .descendant(
          of: find.byType(TvFocusable).at(index),
          matching: find.byWidgetPredicate(
            (Widget widget) => widget is Transform,
          ),
        )
        .first,
  );
  return transform.transform.getMaxScaleOnAxis();
}

Widget _host(Widget child) => MaterialApp(
  home: TvEnvironment(
    child: Scaffold(body: Center(child: child)),
  ),
);

void main() {
  group('focusBounceScale', () {
    test('starts at rest, peaks, then settles above rest', () {
      expect(_scaleAt(0), closeTo(1.0, 1e-9));
      expect(_scaleAt(0.4), closeTo(1.12, 1e-9));
      expect(_scaleAt(1), closeTo(1.06, 1e-9));
      expect(_scaleAt(0.4), greaterThan(_scaleAt(1)));
      expect(_scaleAt(1), greaterThan(_scaleAt(0)));
    });

    test('grows monotonically then shrinks monotonically', () {
      for (double t = 0; t < 0.4; t += 0.02) {
        expect(_scaleAt(t + 0.02), greaterThanOrEqualTo(_scaleAt(t)));
      }
      for (double t = 0.4; t < 1; t += 0.02) {
        expect(_scaleAt(t + 0.02), lessThanOrEqualTo(_scaleAt(t)));
      }
    });

    test('never dips below the unfocused scale', () {
      for (double t = 0; t <= 1; t += 0.01) {
        expect(_scaleAt(t), greaterThanOrEqualTo(1.0));
      }
    });

    test('clamps progress outside 0..1', () {
      expect(_scaleAt(-2), 1.0);
      expect(_scaleAt(5), closeTo(1.06, 1e-9));
    });

    test('the curve adapter reproduces the absolute scale', () {
      const FocusBounceCurve curve = FocusBounceCurve(
        peakScale: 1.12,
        settleScale: 1.06,
      );
      for (final double t in <double>[0, 0.1, 0.25, 0.4, 0.6, 0.8, 1]) {
        final double fraction = curve.transform(t);
        expect(
          1.0 + (1.06 - 1.0) * fraction,
          closeTo(_scaleAt(t), 1e-9),
          reason: 't=$t',
        );
      }
      expect(curve.transform(0.4), greaterThan(1.0), reason: 'overshoot');
    });
  });

  group('TvFocusable bounce', () {
    testWidgets('overshoots then settles above the resting scale', (
      WidgetTester tester,
    ) async {
      final FocusNode a = FocusNode(debugLabel: 'a');
      final FocusNode b = FocusNode(debugLabel: 'b');
      addTearDown(a.dispose);
      addTearDown(b.dispose);

      Widget cell(FocusNode node, {bool bounce = false}) => TvFocusable(
        focusNode: node,
        focusBounce: bounce,
        focusScale: 1.06,
        focusBounceScale: 1.12,
        focusBounceDuration: const Duration(milliseconds: 280),
        child: const SizedBox(width: 100, height: 100),
      );

      await tester.pumpWidget(
        _host(Column(children: <Widget>[cell(a), cell(b, bounce: true)])),
      );
      await tester.pumpAndSettle();

      expect(_transformScaleOf(tester, 1), closeTo(1.0, 0.001));

      b.requestFocus();
      // Focus is applied at the end of a frame, so the rebuild (and the
      // AnimatedScale that starts the bounce) lands on the following frame.
      await tester.pump();
      await tester.pump();
      // 45% of 280ms: just past the 40% peak of the growth phase.
      await tester.pump(const Duration(milliseconds: 126));
      final double peak = _transformScaleOf(tester, 1);
      expect(peak, greaterThan(1.10), reason: 'visible overshoot past 1.06');

      await tester.pumpAndSettle();
      expect(
        _transformScaleOf(tester, 1),
        closeTo(1.06, 0.001),
        reason: 'settles larger than the unfocused 1.0',
      );
    });

    testWidgets('reduced motion suppresses the bounce', (
      WidgetTester tester,
    ) async {
      final FocusNode node = FocusNode(debugLabel: 'reduced');
      addTearDown(node.dispose);

      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: TvEnvironment(
              child: Scaffold(
                body: Center(
                  child: TvFocusable(
                    focusNode: node,
                    focusBounce: true,
                    focusScale: 1.06,
                    focusBounceScale: 1.12,
                    child: const SizedBox(width: 100, height: 100),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(node.hasFocus, isTrue);
      expect(_transformScaleOf(tester, 0), closeTo(1.0, 0.001));
    });
  });

  group('TvGrid bounce defaults', () {
    testWidgets('cells opt into the bounce with a larger rest scale', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _host(
          TvGrid<int>(
            items: const <int>[0, 1, 2, 3],
            itemBuilder: (BuildContext context, int item, int index) =>
                const SizedBox(width: 100, height: 100),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final TvFocusable cell = tester.widget<TvFocusable>(
        find.byType(TvFocusable).first,
      );
      expect(cell.focusBounce, isTrue);
      expect(cell.focusScale, 1.06);
      expect(cell.focusBounceScale, 1.12);
    });
  });
}
