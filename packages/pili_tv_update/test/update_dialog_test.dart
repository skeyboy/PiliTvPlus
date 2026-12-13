import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_core/pili_tv_core.dart' show AppLocale, LocaleSettings;
import 'package:pili_tv_update/pili_tv_update.dart';

/// Seeds the dialog with a release whose body uses Markdown headings/lists.
class _SeededController extends UpdateController {
  @override
  UpdateState build() => UpdateState(
    phase: UpdatePhase.available,
    release: TvRelease(
      version: '0.1.1',
      notes: '### Added\n- version update module',
      htmlUrl: 'https://example.com/release',
    ),
  );
}

void main() {
  setUp(() async {
    // English avoids loading the zh-CN asset bundle in a widget test; the
    // Markdown body itself is language-independent.
    await LocaleSettings.setLocale(AppLocale.en);
  });

  testWidgets('renders release notes as Markdown', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          updateControllerProvider.overrideWith(_SeededController.new),
        ],
        child: const MaterialApp(home: Scaffold(body: UpdateDialog())),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('version update module'), findsOneWidget);
    expect(find.textContaining('###'), findsNothing);
    expect(find.byType(MarkdownBody), findsOneWidget);
  });
}
