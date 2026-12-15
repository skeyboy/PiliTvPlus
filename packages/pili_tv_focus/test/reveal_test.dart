import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';

void main() {
  group('revealTargetOffset', () {
    test('an item already inside the margin band needs no scroll', () {
      expect(
        revealTargetOffset(
          itemStart: 40,
          itemEnd: 80,
          viewportExtent: 200,
          pixels: 0,
          minExtent: 0,
          maxExtent: 200,
        ),
        isNull,
      );
    });

    test('an item past the trailing edge scrolls only by the overflow', () {
      expect(
        revealTargetOffset(
          itemStart: 170,
          itemEnd: 210,
          viewportExtent: 200,
          pixels: 100,
          minExtent: 0,
          maxExtent: 400,
          margin: 12,
        ),
        122,
      );
    });

    test('an item before the leading edge scrolls up by the deficit', () {
      expect(
        revealTargetOffset(
          itemStart: -20,
          itemEnd: 20,
          viewportExtent: 200,
          pixels: 100,
          minExtent: 0,
          maxExtent: 400,
          margin: 12,
        ),
        68,
      );
    });

    test('targets are clamped to the scrollable extent', () {
      expect(
        revealTargetOffset(
          itemStart: 260,
          itemEnd: 300,
          viewportExtent: 200,
          pixels: 0,
          minExtent: 0,
          maxExtent: 50,
          margin: 12,
        ),
        50,
      );
    });
  });

  group('revealInScrollable', () {
    Future<List<BuildContext?>> pumpRail(
      WidgetTester tester,
      ScrollController controller,
    ) async {
      final List<BuildContext?> contexts = List<BuildContext?>.filled(10, null);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              height: 200,
              child: SingleChildScrollView(
                controller: controller,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    for (int i = 0; i < 10; i++)
                      Builder(
                        builder: (BuildContext context) {
                          contexts[i] = context;
                          return SizedBox(height: 40, child: Text('item $i'));
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return contexts;
    }

    testWidgets('stepping between visible items never moves the viewport', (
      WidgetTester tester,
    ) async {
      final ScrollController controller = ScrollController();
      addTearDown(controller.dispose);
      final List<BuildContext?> contexts = await pumpRail(tester, controller);

      revealInScrollable(contexts[1]!);
      await tester.pumpAndSettle();
      expect(controller.offset, 0);

      // Item 5 ends at 240 > 200 - 12, so only that one scrolls; item 4 is
      // already inside the band and must not trigger a follow-up animation.
      revealInScrollable(contexts[5]!);
      await tester.pumpAndSettle();
      final double afterFive = controller.offset;
      expect(afterFive, 52); // 240 - (200 - 12)

      revealInScrollable(contexts[4]!);
      await tester.pumpAndSettle();
      expect(controller.offset, afterFive);
    });

    testWidgets('reveals an out-of-view item with one animation', (
      WidgetTester tester,
    ) async {
      final ScrollController controller = ScrollController();
      addTearDown(controller.dispose);
      final List<BuildContext?> contexts = await pumpRail(tester, controller);

      revealInScrollable(
        contexts[8]!,
        duration: const Duration(milliseconds: 100),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 110));
      expect(controller.offset, 172); // 360 - 188
    });
  });
}
