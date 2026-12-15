import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_feed_provider.g.dart';

/// Immutable snapshot of one feed's paging state.
class HomeFeedState {
  const HomeFeedState({
    this.items = const <VideoCardModel>[],
    this.pages = const <int, List<VideoCardModel>>{},
    this.page = 0,
    this.hasMore = true,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
  });

  /// Flattened, ordered cards consumed by the grid.
  final List<VideoCardModel> items;

  /// Per-page cards. Keeping pages keyed lets a stream emit a cached page and
  /// then a merged network page for the *same* page number without appending
  /// the same videos twice.
  final Map<int, List<VideoCardModel>> pages;
  final int page;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final Object? error;

  HomeFeedState copyWith({
    List<VideoCardModel>? items,
    Map<int, List<VideoCardModel>>? pages,
    int? page,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error,
  }) {
    return HomeFeedState(
      items: items ?? this.items,
      pages: pages ?? this.pages,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      // Errors are cleared explicitly; never carried over by `??`.
      error: error,
    );
  }
}

/// Paging behaviour shared by the home and category feeds.
///
/// Each concrete notifier only supplies [watchPage]; the load/append/retry
/// state machine lives here so the two feeds cannot drift apart. `watchPage`
/// emits a cached page first and then the merged network page (see
/// `CachingPiliRepository`); each emission replaces that page's slice, so the
/// UI shows cached content immediately and updates in place when the network
/// responds — with no duplicate cards.
mixin _FeedPaging {
  HomeFeedState get state;
  set state(HomeFeedState value);
  Ref get ref;

  /// Stream of one page: cached snapshot first, merged network result second.
  Stream<FeedPage> watchPage(int page);

  /// Reset and subscribe to the first page.
  Future<void> load() async {
    if (state.isLoading || state.isLoadingMore) return;
    // Keep existing items visible while the cached page is being read.
    state = state.copyWith(isLoading: true, error: null);
    await _consume(1);
  }

  /// Append the next page; a no-op while loading or at the end of the feed.
  Future<void> loadMore() async {
    final HomeFeedState current = state;
    if (current.isLoading || current.isLoadingMore || !current.hasMore) return;
    if (current.page <= 0) {
      await load();
      return;
    }

    state = current.copyWith(isLoadingMore: true, error: null);
    await _consume(current.page + 1);
  }

  /// Consumes every emission for [page], replacing that page's slice each time
  /// so cache-then-network emissions update in place rather than append twice.
  Future<void> _consume(int page) async {
    try {
      await for (final FeedPage result in watchPage(page)) {
        if (!ref.mounted) return;
        final Map<int, List<VideoCardModel>> pages = Map<int, List<VideoCardModel>>.from(
          state.pages,
        );
        pages[result.page] = result.items;
        final List<int> ordered = pages.keys.toList()..sort();
        final List<VideoCardModel> flat = <VideoCardModel>[
          for (final int key in ordered) ...pages[key]!,
        ];
        state = HomeFeedState(
          items: flat,
          pages: pages,
          page: result.page,
          hasMore: result.hasMore,
          isLoading: false,
          isLoadingMore: false,
        );
      }
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        error: error,
      );
    }
  }

  /// Re-run whichever request failed most recently.
  Future<void> retry() => state.items.isEmpty ? load() : loadMore();
}

/// Per-tab paging controller backed by [getIt]<[PiliRepository]>.
@Riverpod(keepAlive: true)
class HomeFeedNotifier extends _$HomeFeedNotifier with _FeedPaging {
  late FeedTab _tab;

  @override
  HomeFeedState build(FeedTab tab) {
    _tab = tab;
    return const HomeFeedState();
  }

  @override
  Stream<FeedPage> watchPage(int page) =>
      getIt<PiliRepository>().watchFeed(_tab, page: page);
}

/// Identity of a region feed: the top-level region plus an optional
/// second-level sub-region selected on the page's rail.
typedef CategoryFeedKey = ({int rid, int? subRid});

/// Per-region paging controller backed by [getIt]<[PiliRepository]>.
@Riverpod(keepAlive: true)
class CategoryFeedNotifier extends _$CategoryFeedNotifier with _FeedPaging {
  late CategoryFeedKey _key;

  @override
  HomeFeedState build(CategoryFeedKey key) {
    _key = key;
    return const HomeFeedState();
  }

  @override
  Stream<FeedPage> watchPage(int page) => getIt<PiliRepository>()
      .watchCategoryFeed(_key.rid, page: page, subRid: _key.subRid);
}
