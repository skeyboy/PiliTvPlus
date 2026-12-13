import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'auth_providers.dart';

part 'user_library_provider.g.dart';

/// Which of the account's video lists a feed is showing.
enum UserFeedKind {
  /// One favourites folder; [UserFeedKey.id] is its `media_id`.
  favorites,

  /// "Watch later"; [UserFeedKey.id] is unused.
  watchLater,

  /// Watch history; [UserFeedKey.id] is unused.
  history,
}

/// Identity of one account-library feed.
typedef UserFeedKey = ({UserFeedKind kind, int id});

/// Paging state of one account-library feed.
class UserFeedState {
  const UserFeedState({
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

  UserFeedState copyWith({
    List<VideoCardModel>? items,
    int? page,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error,
  }) => UserFeedState(
    items: items ?? this.items,
    page: page ?? this.page,
    hasMore: hasMore ?? this.hasMore,
    isLoading: isLoading ?? this.isLoading,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    // Errors are cleared explicitly, never inherited through `??`.
    error: error,
  );
}

/// Created favourites folders of the signed-in account.
///
/// A guest gets an empty list without a request; the UI turns that into a
/// sign-in hint rather than an error.
@Riverpod(keepAlive: true)
Future<List<UserFolder>> favFolders(Ref ref) async {
  final AuthSession session = ref.watch(authSessionProvider);
  if (!session.isLogin || session.mid <= 0) {
    return const <UserFolder>[];
  }
  return getIt<PiliRepository>().loadFavFolders(mid: session.mid);
}

/// Paged videos of one favourites folder, the watch-later list or history.
@Riverpod(keepAlive: true)
class UserFeed extends _$UserFeed {
  late UserFeedKey _key;

  @override
  UserFeedState build(UserFeedKey key) {
    _key = key;
    return const UserFeedState();
  }

  Future<FeedPage> _fetch(int page) {
    final PiliRepository repository = getIt<PiliRepository>();
    return switch (_key.kind) {
      UserFeedKind.favorites => repository.loadFavFolder(_key.id, page: page),
      UserFeedKind.watchLater => repository.loadWatchLater(page: page),
      UserFeedKind.history => repository.loadHistory(page: page),
    };
  }

  Future<void> load() async {
    if (state.isLoading || state.isLoadingMore) return;
    state = const UserFeedState(isLoading: true);
    try {
      final FeedPage result = await _fetch(1);
      if (!ref.mounted) return;
      state = UserFeedState(
        items: result.items,
        page: result.page,
        hasMore: result.hasMore,
      );
    } catch (error) {
      if (!ref.mounted) return;
      state = UserFeedState(error: error);
    }
  }

  Future<void> loadMore() async {
    final UserFeedState current = state;
    if (current.isLoading || current.isLoadingMore || !current.hasMore) return;
    if (current.page <= 0) {
      await load();
      return;
    }
    state = current.copyWith(isLoadingMore: true, error: null);
    try {
      final FeedPage result = await _fetch(current.page + 1);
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

  Future<void> retry() => state.items.isEmpty ? load() : loadMore();
}
