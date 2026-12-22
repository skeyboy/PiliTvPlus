library;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_detail/pili_tv_detail.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

import 'last_row.dart' show isInLastRow;
import 'providers/home_feed_provider.dart';

/// TV category section: paged video grid for one sidebar region.
///
/// A region page has no decorative heading: the highlighted sidebar entry
/// already names the destination. It does show a rail when the region has
/// second-level categories, because those change what the grid contains.
class TvCategorySection extends ConsumerStatefulWidget {
  const TvCategorySection({required this.rid, super.key});

  /// Top-level region id passed to `/x/web-interface/newlist`.
  final int rid;

  @override
  ConsumerState<TvCategorySection> createState() => _TvCategorySectionState();
}

class _TvCategorySectionState extends ConsumerState<TvCategorySection> {
  static const int _backdropRows = 2;

  /// Index `0` is the synthetic "all sub-categories" choice.
  int _subIndex = 0;

  final TvChoiceRailController _railController = TvChoiceRailController();
  final FocusNode _gridFirstNode = FocusNode(debugLabel: 'TvCategory-first');
  final FocusNode _gridScopeNode = FocusNode(
    debugLabel: 'TvCategory-gridScope',
  );

  @override
  void initState() {
    super.initState();
    // Deferred: providers must not be mutated while the tree is building.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref
          .read(
            categoryFeedProvider(_key(const <CategorySubcategory>[])).notifier,
          )
          .load();
    });
  }

  @override
  void dispose() {
    _gridFirstNode.dispose();
    _gridScopeNode.dispose();
    super.dispose();
  }

  /// The shared catalog has no "all" key yet; keep this label local instead
  /// of regenerating slang for a single TV-only word.
  String get _allLabel =>
      LocaleSettings.currentLocale == AppLocale.en ? 'All' : '全部';

  /// Sub-rail entries: "全部" plus the region's real second-level categories.
  List<String> _labels(List<CategorySubcategory> subs) => <String>[
    _allLabel,
    for (final CategorySubcategory sub in subs) sub.name,
  ];

  CategoryFeedKey _key(List<CategorySubcategory> subs) => (
    rid: widget.rid,
    subRid: _subIndex == 0 || _subIndex > subs.length
        ? null
        : subs[_subIndex - 1].rid,
  );

  bool _handleBack(List<CategorySubcategory> subs) {
    if (subs.isEmpty || !_gridScopeNode.hasFocus) return false;
    _railController.focusSelected();
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<CategorySubcategory>> asyncSub = ref.watch(
      subCategoriesProvider(widget.rid),
    );
    final List<CategorySubcategory> subs =
        asyncSub.value ?? const <CategorySubcategory>[];
    final int selected = _subIndex.clamp(0, subs.length);
    if (selected != _subIndex) _subIndex = selected;

    final CategoryFeedKey key = _key(subs);
    final HomeFeedState feed = ref.watch(categoryFeedProvider(key));

    // A newly selected sub-category has its own idle notifier; start it after
    // the frame instead of mutating a provider during build.
    if (!feed.isLoading &&
        feed.items.isEmpty &&
        feed.error == null &&
        feed.page == 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ref.read(categoryFeedProvider(key).notifier).load();
      });
    }

    return TvBackScope(
      onBack: () => _handleBack(subs),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          TvSpacing.md,
          TvSpacing.sm,
          TvSpacing.md,
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Render the rail while sub-categories are still loading too: a
            // single "全部" chip keeps the rail's height reserved so the grid
            // does not jump down when the real list arrives a frame later.
            if (subs.isNotEmpty || asyncSub.isLoading)
              TvChoiceRail(
                labels: _labels(subs),
                selectedIndex: _subIndex,
                controller: _railController,
                trailingFocusNode: _gridFirstNode,
                downFocusNode: _gridFirstNode,
                onChanged: (int index) {
                  if (index == _subIndex) return;
                  setState(() => _subIndex = index);
                },
              ),
            Expanded(child: _buildFeed(feed, key)),
          ],
        ),
      ),
    );
  }

  Widget _buildFeed(HomeFeedState feed, CategoryFeedKey key) {
    // `page == 0` is the idle state before the post-frame `load()` starts:
    // treat it as loading so the first frame never flashes the empty
    // placeholder and then swaps to the grid (or cache) a frame later.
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
        action: _buildRetry(key),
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
        Expanded(
          child: Focus(
            focusNode: _gridScopeNode,
            canRequestFocus: false,
            child: _buildGrid(feed.items, key, feed.hasMore),
          ),
        ),
        if (feed.error != null) _buildInlineError(feed.error, key),
        _buildFooter(feed),
      ],
    );
  }

  Widget _buildInlineError(Object? error, CategoryFeedKey key) => Padding(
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
        _buildRetry(key),
      ],
    ),
  );

  Widget _buildRetry(CategoryFeedKey key) => TvFocusable(
    onActivate: () => ref.read(categoryFeedProvider(key).notifier).retry(),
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

  Widget _buildGrid(
    List<VideoCardModel> videos,
    CategoryFeedKey key,
    bool hasMore,
  ) => ValueListenableBuilder<int>(
    valueListenable: TvLayoutSettings.gridColumns,
    builder: (BuildContext context, int columns, Widget? _) =>
        TvGrid<VideoCardModel>(
          items: videos,
          crossAxisCount: columns,
          spacing: TvLayoutSettings.spacingFor(columns),
          childAspectRatio: TvLayoutSettings.aspectRatioFor(columns),
          firstNode: _gridFirstNode,
          onExitUp: () => _railController.focusSelected(),
          onItemFocused: (int index) =>
              _onItemFocused(index, videos, key, hasMore),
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

  void _onItemFocused(
    int index,
    List<VideoCardModel> videos,
    CategoryFeedKey key,
    bool hasMore,
  ) {
    // Entering the last row prefetches the next page from any direction, but a
    // one-row/end-of-feed grid must not even call into the paging layer. Row
    // maths follow the live column count, not a fixed tail threshold.
    final int columns = TvLayoutSettings.gridColumns.value;
    if (hasMore && isInLastRow(index, videos.length, columns)) {
      ref.read(categoryFeedProvider(key).notifier).loadMore();
    }
    TvBackdropScope.maybeOf(
      context,
    )?.show(index ~/ columns < _backdropRows ? videos[index].coverUrl : null);
  }

  void _activate(VideoCardModel video) {
    // Detail is a full-screen page owned by the root router.
    context.router.root.push(TvDetailRoute(bvid: video.id));
  }
}
