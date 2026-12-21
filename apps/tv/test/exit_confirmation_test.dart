import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_shell/pili_tv_shell.dart';

void main() {
  testWidgets(
    'exit confirmation defaults to Cancel and exits only on Confirm',
    (WidgetTester tester) async {
      final List<bool> outcomes = <bool>[];

      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: TvEnvironment(
              child: TvNavigation(
                child: Scaffold(
                  body: Center(
                    child: Builder(
                      builder: (BuildContext context) => ElevatedButton(
                        onPressed: () async {
                          outcomes.add(await showExitConfirmation(context));
                        },
                        child: const Text('show'),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('show'));
      await tester.pumpAndSettle();
      expect(find.byType(ExitConfirmationDialog), findsOneWidget);

      // Cancel is the autofocus target: a stray OK press must not exit.
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(outcomes, <bool>[false]);

      await tester.tap(find.text('show'));
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(outcomes, <bool>[false, true]);
    },
  );
}
