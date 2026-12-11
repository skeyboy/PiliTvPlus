library;

import 'package:flutter_riverpod/flutter_riverpod.dart' show Ref;
import 'package:flutter_riverpod/legacy.dart'
    show StateNotifier, StateNotifierProvider;
import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';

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

/// Per-tab paging controller backed by [getIt]<[PiliRepository]>.
final homeFeedProvider =
    StateNotifierProvider.family<FeedNotifier, HomeFeedState, FeedTab>(
      (Ref ref, FeedTab tab) => FeedNotifier(
        (int page) => getIt<PiliRepository>().loadFeed(tab, page: page),
      ),
    );

/// Per-region paging controller backed by [getIt]<[PiliRepository]>.
final categoryFeedProvider =
    StateNotifierProvider.family<FeedNotifier, HomeFeedState, int>(
      (Ref ref, int rid) => FeedNotifier(
        (int page) => getIt<PiliRepository>().loadCategoryFeed(rid, page: page),
      ),
    );

/// Paging controller whose page loader is injected by the provider.
class FeedNotifier extends StateNotifier<HomeFeedState> {
  FeedNotifier(this._load) : super(const HomeFeedState());

  final Future<FeedPage> Function(int page) _load;

  /// Reset and fetch the first page.
  Future<void> load() async {
    if (state.isLoading || state.isLoadingMore) return;
    state = const HomeFeedState(isLoading: true);
    try {
      final FeedPage result = await _load(1);
      if (!mounted) return;
      state = HomeFeedState(
        items: result.items,
        page: result.page,
        hasMore: result.hasMore,
      );
    } catch (error) {
      if (!mounted) return;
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
      final FeedPage result = await _load(current.page + 1);
      if (!mounted) return;
      state = state.copyWith(
        items: <VideoCardModel>[...state.items, ...result.items],
        page: result.page,
        hasMore: result.hasMore,
        isLoadingMore: false,
        error: null,
      );
    } catch (error) {
      if (!mounted) return;
      state = state.copyWith(isLoadingMore: false, error: error);
    }
  }

  /// Re-run whichever request failed most recently.
  Future<void> retry() => state.items.isEmpty ? load() : loadMore();
}
