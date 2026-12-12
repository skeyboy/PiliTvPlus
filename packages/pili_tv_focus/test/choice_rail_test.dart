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
  group('TvChoiceRailController', () {
    testWidgets('focusSelected brings the remote back from the content', (
      WidgetTester tester,
    ) async {
      final TvChoiceRailController controller = TvChoiceRailController();
      final List<int> changed = <int>[];
      final FocusNode below = FocusNode(debugLabel: 'below');
      addTearDown(below.dispose);

      await tester.pumpWidget(
        _host(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TvChoiceRail(
                labels: const <String>['推荐', '热门', '排行'],
                selectedIndex: 1,
                controller: controller,
                downFocusNode: below,
                onChanged: changed.add,
              ),
              Focus(
                focusNode: below,
                child: const SizedBox(width: 120, height: 40, child: Text('x')),
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(controller.isAttached, isTrue);

      below.requestFocus();
      await tester.pumpAndSettle();
      expect(controller.hasFocus, isFalse);

      controller.focusSelected();
      await tester.pumpAndSettle();
      expect(controller.hasFocus, isTrue);
      expect(changed, isEmpty, reason: 'focus alone must not switch tabs');
    });

    testWidgets('hasFocus reports loss when the remote leaves the rail', (
      WidgetTester tester,
    ) async {
      final TvChoiceRailController controller = TvChoiceRailController();
      final FocusNode below = FocusNode(debugLabel: 'below');
      addTearDown(below.dispose);

      await tester.pumpWidget(
        _host(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TvChoiceRail(
                labels: const <String>['推荐', '热门'],
                selectedIndex: 0,
                controller: controller,
                downFocusNode: below,
              ),
              Focus(
                focusNode: below,
                child: const SizedBox(width: 120, height: 40, child: Text('x')),
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      controller.focusSelected();
      await tester.pumpAndSettle();
      expect(controller.hasFocus, isTrue);

      // ArrowDown hands the remote to the content below (the page reads this
      // to decide that Back should come back up to the rail).
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(below.hasFocus, isTrue);
      expect(controller.hasFocus, isFalse);
    });

    testWidgets('an unattached controller reports no focus', (
      WidgetTester tester,
    ) async {
      final TvChoiceRailController controller = TvChoiceRailController();
      expect(controller.isAttached, isFalse);
      expect(controller.hasFocus, isFalse);

      // Must not throw when the page calls it before the rail is mounted.
      expect(controller.focusSelected, returnsNormally);
    });
  });
}
