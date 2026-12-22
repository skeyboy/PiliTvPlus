import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_core/pili_tv_core.dart' show AppLocale, LocaleSettings;
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_home/src/providers/home_feed_provider.dart';
import 'package:pili_tv_home/src/tv_home_section.dart';

VideoCardModel _card(String id) => VideoCardModel(
  id: id,
  title: 'title-$id',
  coverUrl: 'https://img/$id.png',
  author: 'author-$id',
);

List<String> _ids(HomeFeedState state) =>
    state.items.map((VideoCardModel video) => video.id).toList();

/// Controllable notifier: records requested pages and lets each test decide
/// exactly when a page's cache/network emissions arrive.
class _ScriptedNotifier extends HomeFeedNotifier {
  final Map<int, StreamController<FeedPage>> _controllers =
      <int, StreamController<FeedPage>>{};
  final List<int> requested = <int>[];

  @override
  Stream<FeedPage> watchPage(int page) {
    requested.add(page);
    final StreamController<FeedPage> controller = StreamController<FeedPage>();
    _controllers[page] = controller;
    return controller.stream;
  }

  void emit(int page, List<String> ids, {required bool hasMore}) {
    _controllers[page]!.add(
      FeedPage(
        items: <VideoCardModel>[for (final String id in ids) _card(id)],
        page: page,
        hasMore: hasMore,
      ),
    );
  }

  void fail(int page, Object error) => _controllers[page]!.addError(error);

  void closePage(int page) => _controllers[page]!.close();

  void closeAll() {
    for (final StreamController<FeedPage> controller in _controllers.values) {
      if (!controller.isClosed) controller.close();
    }
  }
}

Future<void> _pump() => Future<void>.delayed(Duration.zero);

void main() {
  late _ScriptedNotifier notifier;
  late ProviderContainer container;

  setUp(() {
    notifier = _ScriptedNotifier();
    container = ProviderContainer(
      overrides: [
        homeFeedProvider(FeedTab.recommend).overrideWith(() => notifier),
      ],
    );
    container.read(homeFeedProvider(FeedTab.recommend).notifier);
  });

  tearDown(() {
    notifier.closeAll();
    container.dispose();
  });

  test(
    'cache page then network merge replaces the slice without duplicates',
    () async {
      final Future<void> loading = notifier.load();
      expect(notifier.requested, <int>[1]);
      expect(notifier.state.isLoading, isTrue);

      notifier.emit(1, <String>['a', 'b'], hasMore: true);
      await _pump();
      expect(_ids(notifier.state), <String>['a', 'b']);
      // The cached slice is visible, but the network merge is still in flight.
      expect(notifier.state.isLoading, isTrue);
      expect(notifier.state.page, 1);

      notifier.emit(1, <String>['a', 'b', 'c'], hasMore: true);
      notifier.closeAll();
      await loading;
      expect(_ids(notifier.state), <String>['a', 'b', 'c']);
      expect(notifier.state.isLoading, isFalse);
      expect(notifier.requested, <int>[1]);
    },
  );

  test('repeated load is idempotent - no duplicate page-one request', () async {
    final Future<void> loading = notifier.load();
    notifier.emit(1, <String>['a'], hasMore: false);
    notifier.closeAll();
    await loading;

    await notifier.load();
    await notifier.load();
    expect(notifier.requested, <int>[1]);
    expect(_ids(notifier.state), <String>['a']);
  });

  test(
    'focus prefetch appends page two once and guards concurrent loadMore',
    () async {
      final Future<void> loading = notifier.load();
      notifier.emit(1, <String>['a', 'b'], hasMore: true);
      notifier.closeAll();
      await loading;

      final Future<void> more = notifier.loadMore();
      await notifier.loadMore();
      expect(notifier.requested, <int>[1, 2]);

      notifier.emit(2, <String>['c', 'd'], hasMore: false);
      notifier.closeAll();
      await more;

      expect(_ids(notifier.state), <String>['a', 'b', 'c', 'd']);
      expect(notifier.state.page, 2);
      expect(notifier.requested, <int>[1, 2]);
    },
  );

  test(
    'cached emission keeps loadMore locked until the network stream closes',
    () async {
      final Future<void> loading = notifier.load();
      notifier.emit(1, <String>['a'], hasMore: true);
      await _pump();
      expect(notifier.state.isLoading, isTrue);

      // A focus event on the one visible row must not start page two while
      // page one's cached slice is already on screen but its network merge is
      // still running.
      await notifier.loadMore();
      expect(notifier.requested, <int>[1]);

      notifier.closeAll();
      await loading;
      expect(notifier.state.isLoading, isFalse);

      final Future<void> more = notifier.loadMore();
      expect(notifier.requested, <int>[1, 2]);
      notifier.emit(2, <String>['b'], hasMore: false);
      notifier.closeAll();
      await more;
    },
  );

  test('empty page is terminal even when upstream says hasMore', () async {
    final Future<void> loading = notifier.load();
    notifier.emit(1, <String>['a'], hasMore: true);
    notifier.closeAll();
    await loading;

    final Future<void> more = notifier.loadMore();
    notifier.emit(2, <String>[], hasMore: true);
    notifier.closeAll();
    await more;

    expect(notifier.state.hasMore, isFalse);
    await notifier.loadMore();
    expect(notifier.requested, <int>[1, 2]);
  });

  test(
    'cached page two keeps the append lock until its stream closes',
    () async {
      final Future<void> loading = notifier.load();
      notifier.emit(1, <String>['a'], hasMore: true);
      notifier.closePage(1);
      await loading;

      final Future<void> more = notifier.loadMore();
      notifier.emit(2, <String>['b'], hasMore: true);
      await _pump();
      expect(_ids(notifier.state), <String>['a', 'b']);
      expect(notifier.state.page, 2);
      expect(notifier.state.isLoadingMore, isTrue);

      // Focusing the newly visible last row again must not start page three
      // while page two's network merge is still in flight.
      await notifier.loadMore();
      expect(notifier.requested, <int>[1, 2]);

      notifier.emit(2, <String>['b', 'b2'], hasMore: false);
      notifier.closePage(2);
      await more;
      expect(_ids(notifier.state), <String>['a', 'b', 'b2']);
      expect(notifier.state.hasMore, isFalse);
      expect(notifier.state.isLoadingMore, isFalse);

      await notifier.loadMore();
      expect(notifier.requested, <int>[1, 2]);
    },
  );

  test(
    'first-page error is surfaced and retry re-subscribes page one',
    () async {
      final Future<void> loading = notifier.load();
      notifier.fail(1, StateError('offline'));
      notifier.closeAll();
      await loading;

      expect(notifier.state.error, isA<StateError>());
      expect(notifier.state.items, isEmpty);
      expect(notifier.state.isLoading, isFalse);

      final Future<void> retrying = notifier.retry();
      expect(notifier.requested, <int>[1, 1]);
      notifier.emit(1, <String>['ok'], hasMore: false);
      notifier.closeAll();
      await retrying;

      expect(notifier.state.error, isNull);
      expect(_ids(notifier.state), <String>['ok']);
    },
  );

  test('loadMore is a no-op at end of feed', () async {
    final Future<void> loading = notifier.load();
    notifier.emit(1, <String>['only'], hasMore: false);
    notifier.closeAll();
    await loading;

    await notifier.loadMore();
    expect(notifier.requested, <int>[1]);
  });

  testWidgets('idle feed page starts page-one load from build', (
    WidgetTester tester,
  ) async {
    await LocaleSettings.setLocale(AppLocale.en);
    // A fresh notifier: Riverpod notifiers must not be shared across scopes.
    final _ScriptedNotifier widgetNotifier = _ScriptedNotifier();
    final ProviderContainer widgetContainer = ProviderContainer(
      overrides: [
        homeFeedProvider(FeedTab.recommend).overrideWith(() => widgetNotifier),
      ],
    );
    addTearDown(() {
      widgetNotifier.closeAll();
      widgetContainer.dispose();
    });

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: widgetContainer,
        child: const MaterialApp(
          home: Scaffold(body: TvHomeFeedPage(tab: FeedTab.recommend)),
        ),
      ),
    );
    await tester.pump();

    expect(widgetNotifier.requested, <int>[1]);
  });

  testWidgets('one-row end-of-feed grid does not prefetch page two', (
    WidgetTester tester,
  ) async {
    await LocaleSettings.setLocale(AppLocale.en);
    final _ScriptedNotifier widgetNotifier = _ScriptedNotifier();
    final ProviderContainer widgetContainer = ProviderContainer(
      overrides: [
        homeFeedProvider(FeedTab.recommend).overrideWith(() => widgetNotifier),
      ],
    );
    addTearDown(() {
      widgetNotifier.closeAll();
      widgetContainer.dispose();
    });

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: widgetContainer,
        child: const MaterialApp(
          home: Scaffold(body: TvHomeFeedPage(tab: FeedTab.recommend)),
        ),
      ),
    );
    await tester.pump();
    expect(widgetNotifier.requested, <int>[1]);

    widgetNotifier.emit(1, <String>['a', 'b', 'c', 'd'], hasMore: false);
    widgetNotifier.closeAll();
    await tester.pumpAndSettle();

    // The first card autofocuses. In a one-row grid it is also in the last row,
    // but an exhausted feed must not call loadMore at all.
    expect(widgetNotifier.requested, <int>[1]);
  });
}
