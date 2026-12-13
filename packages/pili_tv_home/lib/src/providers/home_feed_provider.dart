import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_feed_provider.g.dart';

/// Immutable snapshot of one feed's paging state.
class HomeFeedState {
  const HomeFeedState({
    this.items = const <VideoCardModel>[],
    this.page = 0,
    this.hasMore = true,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
  });

  final List<VideoCardModel> items;
  final int page;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final Object? error;

  HomeFeedState copyWith({
    List<VideoCardModel>? items,
    int? page,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error,
  }) {
    return HomeFeedState(
      items: items ?? this.items,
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
/// Each concrete notifier only supplies [fetchPage]; the load/append/retry
/// state machine lives here so the two feeds cannot drift apart.
///
/// The mixin stays unconstrained on purpose: codegen Notifiers extend the
/// internal `$Notifier`, not the public `Notifier`, so the members it relies on
/// (`state`, `ref`) are declared abstract and satisfied by the generated base.
mixin _FeedPaging {
  HomeFeedState get state;
  set state(HomeFeedState value);
  Ref get ref;

  /// Loads one page from the repository.
  Future<FeedPage> fetchPage(int page);

  /// Reset and fetch the first page.
  Future<void> load() async {
    if (state.isLoading || state.isLoadingMore) return;
    state = const HomeFeedState(isLoading: true);
    try {
      final FeedPage result = await fetchPage(1);
      if (!ref.mounted) return;
      state = HomeFeedState(
        items: result.items,
        page: result.page,
        hasMore: result.hasMore,
      );
    } catch (error) {
      if (!ref.mounted) return;
      state = HomeFeedState(error: error);
    }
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
    try {
      final FeedPage result = await fetchPage(current.page + 1);
      if (!ref.mounted) return;
      state = state.copyWith(
        items: <VideoCardModel>[...state.items, ...result.items],
        page: result.page,
        hasMore: result.hasMore,
        isLoadingMore: false,
        error: null,
      );
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoadingMore: false, error: error);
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
  Future<FeedPage> fetchPage(int page) =>
      getIt<PiliRepository>().loadFeed(_tab, page: page);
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
  Future<FeedPage> fetchPage(int page) => getIt<PiliRepository>()
      .loadCategoryFeed(_key.rid, page: page, subRid: _key.subRid);
}
