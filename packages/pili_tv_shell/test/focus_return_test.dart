import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_shell/pili_tv_shell.dart';

void main() {
  testWidgets('Right from the rail returns to the grid cell it left', (
    WidgetTester tester,
  ) async {
    final List<int> focused = <int>[];
    await tester.pumpWidget(
      MaterialApp(
        home: TvEnvironment(
          child: TvShell(
            sections: const <TvShellSection>[
              TvShellSection(
                label: 'Home',
                icon: Icons.home_outlined,
                selectedIcon: Icons.home,
              ),
              TvShellSection(
                label: 'Profile',
                icon: Icons.person_outlined,
                selectedIcon: Icons.person,
              ),
            ],
            selectedIndex: 0,
            onSelect: (_) {},
            onActivate: (_) {},
            content: TvGrid<int>(
              items: List<int>.generate(8, (int index) => index),
              crossAxisCount: 4,
              onItemFocused: focused.add,
              itemBuilder: (BuildContext context, int item, int index) =>
                  SizedBox(width: 120, height: 120, child: Text('cell $item')),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Enter the content pane; with no memory it starts on the first cell.
    await _press(tester, LogicalKeyboardKey.arrowRight);
    expect(focused.last, 0);

    // Walk to the first cell of the second row, then leave for the rail from
    // that row's left edge.
    for (int i = 0; i < 4; i++) {
      await _press(tester, LogicalKeyboardKey.arrowRight);
    }
    expect(focused.last, 4);
    await _press(tester, LogicalKeyboardKey.arrowLeft);

    // Right must restore cell 4, not the first focusable of the content pane.
    await _press(tester, LogicalKeyboardKey.arrowRight);
    expect(focused.last, 4);
  });
}

Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}
