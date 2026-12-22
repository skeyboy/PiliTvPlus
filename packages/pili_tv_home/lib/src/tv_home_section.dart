library;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_detail/pili_tv_detail.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

import 'home_routes.gr.dart';
import 'last_row.dart' show isInLastRow;
import 'providers/home_feed_provider.dart';

/// TV home shell: a route-owned choice rail above the active feed page.
///
/// The four feeds are child routes of [TvHomeRoute], so switching tabs goes
/// through `AutoTabsRouter` instead of a local index. Only the active page is
/// built on first use (`lazyLoad`); once visited, each tab stays alive in the
/// indexed stack and keeps its paged provider state.
@RoutePage(name: 'TvHomeRoute')
class TvHomeSection extends ConsumerStatefulWidget {
  const TvHomeSection({super.key});

  @override
  ConsumerState<TvHomeSection> createState() => _TvHomeSectionState();
}

class _TvHomeSectionState extends ConsumerState<TvHomeSection> {
  static const List<FeedTab> _tabs = <FeedTab>[
    FeedTab.recommend,
    FeedTab.popular,
    FeedTab.ranking,
    FeedTab.bangumi,
  ];

  /// Lets the active feed send ArrowUp back to the highlighted rail choice.
  final TvChoiceRailController _railController = TvChoiceRailController();

  List<String> _tabLabels() => <String>[
    t.home.sections.recommend,
    t.home.sections.popular,
    t.home.sections.ranking,
    t.home.sections.bangumi,
  ];

  @override
  Widget build(BuildContext context) => TvBackScope(
    onBack: _handleBack,
    child: TvHomeRailScope(controller: _railController, child: _buildTabs()),
  );

  /// The rail and the routed feed it controls.
  Widget _buildTabs() => Padding(
    padding: const EdgeInsets.fromLTRB(
      TvSpacing.md,
      TvSpacing.sm,
      TvSpacing.md,
      0,
    ),
    child: AutoTabsRouter(
      // The tab list is fixed and tiny; declaring it here keeps the rail
      // and its destinations in the exact same order.
      routes: const <PageRouteInfo>[
        TvHomeRecommendRoute(),
        TvHomePopularRoute(),
        TvHomeRankingRoute(),
        TvHomeBangumiRoute(),
      ],
      lazyLoad: true,
      duration: Duration.zero,
      builder: (BuildContext context, Widget child) {
        final TabsRouter tabs = AutoTabsRouter.of(context, watch: true);
        final int index = tabs.activeIndex.clamp(0, _tabs.length - 1);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TvChoiceRail(
              labels: _tabLabels(),
              selectedIndex: index,
              controller: _railController,
              onChanged: tabs.setActiveIndex,
            ),
            const SizedBox(height: TvSpacing.xs),
            Expanded(child: child),
          ],
        );
      },
    ),
  );

  /// Back on a card parks the remote on the tab rail instead of dropping out
  /// of the section, which is what the user aimed at when they entered it.
  ///
  /// From the rail itself this returns false so the event keeps travelling to
  /// the router/shell, exactly as before.
  bool _handleBack() {
    if (_railController.hasFocus) return false;
    if (!_railController.isAttached) return false;
    _railController.focusSelected();
    return true;
  }
}

/// Gives a tab page access to the shell rail without threading a controller
/// through generated route constructors.
class TvHomeRailScope extends InheritedWidget {
  const TvHomeRailScope({
    required this.controller,
    required super.child,
    super.key,
  });

  final TvChoiceRailController controller;

  static TvHomeRailScope of(BuildContext context) {
    final TvHomeRailScope? scope = context
        .dependOnInheritedWidgetOfExactType<TvHomeRailScope>();
    assert(scope != null, 'TvHomeRailScope is missing above this page');
    return scope!;
  }

  @override
  bool updateShouldNotify(TvHomeRailScope oldWidget) => false;
}

/// One home feed page. Route wrappers only choose [tab]; all paging and focus
/// behaviour lives here so the four tabs cannot drift apart.
class TvHomeFeedPage extends ConsumerStatefulWidget {
  const TvHomeFeedPage({required this.tab, super.key});

  final FeedTab tab;

  @override
  ConsumerState<TvHomeFeedPage> createState() => _TvHomeFeedPageState();
}

class _TvHomeFeedPageState extends ConsumerState<TvHomeFeedPage> {
  static const int _backdropRows = 2;

  /// One pending post-frame load at a time. Repeated builds must not queue
  /// duplicate requests; the flag clears when the callback actually runs.
  bool _loadScheduled = false;

  @override
  Widget build(BuildContext context) {
    final HomeFeedState feed = ref.watch(homeFeedProvider(widget.tab));
    _ensureLoaded(feed);
    return _buildFeed(feed);
  }

  /// Starts page one whenever this tab observes a truly idle feed.
  ///
  /// AutoTabsRouter creates each page lazily and keeps it alive, so initState
  /// runs at most once and cannot recover a tab whose single post-frame
  /// callback was missed (built offstage, unmounted in that frame, or left
  /// idle after an interrupted load). Checking from build covers first
  /// visits, re-visits and ordinary rebuilds alike. `load()` is idempotent,
  /// so extra checks never duplicate a network request.
  void _ensureLoaded(HomeFeedState feed) {
    if (_loadScheduled) return;
    // An errored feed waits for the explicit Retry button instead of looping.
    if (feed.isLoading ||
        feed.isLoadingMore ||
        feed.error != null ||
        feed.page > 0 ||
        feed.items.isNotEmpty) {
      return;
    }
    _loadScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadScheduled = false;
      if (!mounted) return;
      ref.read(homeFeedProvider(widget.tab).notifier).load();
    });
  }

  Widget _buildFeed(HomeFeedState feed) {
    // Idle (`page == 0`) is shown as loading: `load()` only starts in a
    // post-frame callback, and flashing the empty placeholder in between
    // would make every first visit blink before the grid appears.
    if (feed.items.isEmpty &&
        feed.error == null &&
        (feed.isLoading || feed.page == 0)) {
      return _status(Icons.hourglass_top, t.common.loading);
    }
    if (feed.error != null && feed.items.isEmpty) {
      return _status(
        Icons.error_outline,
        t.common.error,
        subtitle: feed.error?.toString(),
        action: _buildRetry(),
      );
    }
    if (feed.items.isEmpty) {
      return _status(
        Icons.video_library_outlined,
        t.placeholder.title,
        subtitle: t.placeholder.description,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(child: _buildGrid(feed.items, feed.hasMore)),
        if (feed.error != null) _buildInlineError(feed.error),
        _buildFooter(feed),
      ],
    );
  }

  Widget _buildInlineError(Object? error) => Padding(
    padding: const EdgeInsets.symmetric(vertical: TvSpacing.xs),
    child: Row(
      children: <Widget>[
        const Icon(Icons.error_outline, size: 18, color: TvPalette.error),
        const SizedBox(width: TvSpacing.sm),
        Expanded(
          child: Text(
            error?.toString() ?? t.common.error,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: TvPalette.error, fontSize: 14),
          ),
        ),
        const SizedBox(width: TvSpacing.sm),
        _buildRetry(),
      ],
    ),
  );

  Widget _buildRetry() => TvFocusable(
    onActivate: () => ref.read(homeFeedProvider(widget.tab).notifier).retry(),
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: TvSpacing.md,
        vertical: TvSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: TvPalette.primary),
      ),
      child: Text(
        t.common.retry,
        style: const TextStyle(
          color: TvPalette.onBackground,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );

  /// Compact paging footer: spinner while appending, end marker at the tail.
  Widget _buildFooter(HomeFeedState feed) {
    if (feed.isLoadingMore) {
      return Padding(
        padding: const EdgeInsets.only(top: TvSpacing.xs),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: TvSpacing.xs),
            Text(
              t.common.loading,
              style: const TextStyle(
                color: TvPalette.onBackgroundMuted,
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }
    if (!feed.hasMore) {
      return Padding(
        padding: const EdgeInsets.only(top: TvSpacing.xs),
        child: Center(
          child: Text(
            t.common.end,
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 14,
            ),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _status(
    IconData icon,
    String message, {
    String? subtitle,
    Widget? action,
  }) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 52, color: TvPalette.onBackgroundMuted),
          const SizedBox(height: TvSpacing.md),
          Text(
            message,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (subtitle != null) ...<Widget>[
            const SizedBox(height: TvSpacing.xs),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: TvPalette.onBackgroundMuted,
                fontSize: 16,
              ),
            ),
          ],
          if (action != null) ...<Widget>[
            const SizedBox(height: TvSpacing.md),
            action,
          ],
        ],
      ),
    );
  }

  Widget _buildGrid(List<VideoCardModel> videos, bool hasMore) =>
      ValueListenableBuilder<int>(
        valueListenable: TvLayoutSettings.gridColumns,
        builder: (BuildContext context, int columns, Widget? _) =>
            TvGrid<VideoCardModel>(
              items: videos,
              crossAxisCount: columns,
              spacing: TvLayoutSettings.spacingFor(columns),
              childAspectRatio: TvLayoutSettings.aspectRatioFor(columns),
              onItemFocused: (int index) =>
                  _onItemFocused(index, videos, hasMore),
              onExitUp: () =>
                  TvHomeRailScope.of(context).controller.focusSelected(),
              onItemActivate: (int index) => _activate(videos[index]),
              itemBuilder:
                  (BuildContext context, VideoCardModel video, int index) =>
                      TvVideoCard(
                        data: _cardData(video),
                        onTap: () => _activate(video),
                      ),
            ),
      );

  TvVideoCardData _cardData(VideoCardModel video) {
    final String author = video.author.trim();
    final String badge = video.badge.trim();
    return TvVideoCardData(
      title: video.title,
      subtitle: author.isEmpty ? t.video.unknownAuthor : author,
      coverUrl: video.coverUrl,
      badge: badge.isEmpty ? null : badge,
      durationSeconds: video.durationSeconds,
      viewCount: video.viewCount,
      danmakuCount: video.danmakuCount,
    );
  }

  void _onItemFocused(int index, List<VideoCardModel> videos, bool hasMore) {
    // Row maths must follow the live density, not the compile-time default.
    // Entering the last row prefetches the next page from any direction, but a
    // one-row/end-of-feed grid must not even call into the paging layer.
    final int columns = TvLayoutSettings.gridColumns.value;
    if (hasMore && isInLastRow(index, videos.length, columns)) {
      ref.read(homeFeedProvider(widget.tab).notifier).loadMore();
    }
    // The cover only stays behind the page while the remote is on the first
    // two rows; deeper scrolling returns to the plain background. The shell
    // paints it full-screen, sidebar included.
    TvBackdropScope.maybeOf(
      context,
    )?.show(index ~/ columns < _backdropRows ? videos[index].coverUrl : null);
  }

  void _activate(VideoCardModel video) {
    // Detail is a full-screen root route: the shell stays alive underneath so
    // popping it restores the exact home tab and its scroll/paging state.
    context.router.root.push(TvDetailRoute(bvid: video.id));
  }
}
