library;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_detail/pili_tv_detail.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

import 'providers/home_feed_provider.dart';

/// TV home section: tab rail and a focusable, paged video grid.
@RoutePage(name: 'TvHomeRoute')
class TvHomeSection extends ConsumerStatefulWidget {
  const TvHomeSection({super.key});

  @override
  ConsumerState<TvHomeSection> createState() => _TvHomeSectionState();
}

class _TvHomeSectionState extends ConsumerState<TvHomeSection> {
  /// Focus position (within the last three cells) that prefetches the next
  /// page, so scrolling never reaches a hard bottom.
  static const int _prefetchThreshold = 3;


  /// Rows that keep the focused cover as the page backdrop.
  static const int _backdropRows = 2;

  static const List<FeedTab> _tabs = <FeedTab>[
    FeedTab.recommend,
    FeedTab.popular,
    FeedTab.ranking,
    FeedTab.bangumi,
  ];

  int _selectedIndex = 0;

  final TvChoiceRailController _railController = TvChoiceRailController();


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(homeFeedProvider(_tabs[_selectedIndex]).notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final FeedTab selectedTab = _tabs[_selectedIndex];
    final HomeFeedState feed = ref.watch(homeFeedProvider(selectedTab));

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        TvSpacing.md,
        TvSpacing.sm,
        TvSpacing.md,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          TvChoiceRail(
            labels: _tabLabels(),
            selectedIndex: _selectedIndex,
            controller: _railController,
            onChanged: _selectTab,
          ),
          const SizedBox(height: TvSpacing.xs),
          Expanded(child: _buildFeed(feed, selectedTab)),
        ],
      ),
    );
  }

  List<String> _tabLabels() => <String>[
    t.home.sections.recommend,
    t.home.sections.popular,
    t.home.sections.ranking,
    t.home.sections.bangumi,
  ];

  void _selectTab(int index) {
    if (index < 0 || index >= _tabs.length || index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
    // Each tab keeps its own paged notifier, so switching back shows the
    // cached pages instead of flashing a loading state.
    final FeedTab nextTab = _tabs[index];
    if (ref.read(homeFeedProvider(nextTab)).items.isEmpty) {
      ref.read(homeFeedProvider(nextTab).notifier).load();
    }
  }

  Widget _buildFeed(HomeFeedState feed, FeedTab tab) {
    if (feed.isLoading && feed.items.isEmpty) {
      return _status(Icons.hourglass_top, t.common.loading);
    }
    if (feed.error != null && feed.items.isEmpty) {
      return _status(
        Icons.error_outline,
        t.common.error,
        subtitle: feed.error?.toString(),
        action: _buildRetry(tab),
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
        Expanded(child: _buildGrid(feed.items, tab)),
        if (feed.error != null) _buildInlineError(feed.error, tab),
        _buildFooter(feed),
      ],
    );
  }

  Widget _buildInlineError(Object? error, FeedTab tab) => Padding(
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
        _buildRetry(tab),
      ],
    ),
  );

  Widget _buildRetry(FeedTab tab) => TvFocusable(
    onActivate: () => ref.read(homeFeedProvider(tab).notifier).retry(),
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

  Widget _buildGrid(List<VideoCardModel> videos, FeedTab tab) =>
      ValueListenableBuilder<int>(
        valueListenable: TvLayoutSettings.gridColumns,
        builder: (BuildContext context, int columns, Widget? _) =>
            TvGrid<VideoCardModel>(
              items: videos,
              crossAxisCount: columns,
              spacing: TvLayoutSettings.spacingFor(columns),
              childAspectRatio: TvLayoutSettings.aspectRatioFor(columns),
              onItemFocused: (int index) => _onItemFocused(index, videos, tab),
              onExitUp: _railController.focusSelected,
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

  void _onItemFocused(int index, List<VideoCardModel> videos, FeedTab tab) {
    if (index >= videos.length - _prefetchThreshold) {
      ref.read(homeFeedProvider(tab).notifier).loadMore();
    }
    // The cover only stays behind the page while the remote is on the first
    // two rows; deeper scrolling returns to the plain background. The shell
    // paints it full-screen, sidebar included.
    // Row maths must follow the live density, not the compile-time default.
    final int columns = TvLayoutSettings.gridColumns.value;
    TvBackdropScope.maybeOf(context)?.show(
      index ~/ columns < _backdropRows ? videos[index].coverUrl : null,
    );
  }

  void _activate(VideoCardModel video) {
    // Detail is a full-screen page owned by the root router.
    context.router.root.push(TvDetailRoute(bvid: video.id));
  }
}
