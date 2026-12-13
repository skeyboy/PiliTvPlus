// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_feed_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Per-tab paging controller backed by [getIt]<[PiliRepository]>.

@ProviderFor(HomeFeedNotifier)
final homeFeedProvider = HomeFeedNotifierFamily._();

/// Per-tab paging controller backed by [getIt]<[PiliRepository]>.
final class HomeFeedNotifierProvider
    extends $NotifierProvider<HomeFeedNotifier, HomeFeedState> {
  /// Per-tab paging controller backed by [getIt]<[PiliRepository]>.
  HomeFeedNotifierProvider._({
    required HomeFeedNotifierFamily super.from,
    required FeedTab super.argument,
  }) : super(
         retry: null,
         name: r'homeFeedProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$homeFeedNotifierHash();

  @override
  String toString() {
    return r'homeFeedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  HomeFeedNotifier create() => HomeFeedNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeFeedState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeFeedState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is HomeFeedNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$homeFeedNotifierHash() => r'b077877fe26c1f6fb5d5588fcff1f0b61a63138a';

/// Per-tab paging controller backed by [getIt]<[PiliRepository]>.

final class HomeFeedNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          HomeFeedNotifier,
          HomeFeedState,
          HomeFeedState,
          HomeFeedState,
          FeedTab
        > {
  HomeFeedNotifierFamily._()
    : super(
        retry: null,
        name: r'homeFeedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Per-tab paging controller backed by [getIt]<[PiliRepository]>.

  HomeFeedNotifierProvider call(FeedTab tab) =>
      HomeFeedNotifierProvider._(argument: tab, from: this);

  @override
  String toString() => r'homeFeedProvider';
}

/// Per-tab paging controller backed by [getIt]<[PiliRepository]>.

abstract class _$HomeFeedNotifier extends $Notifier<HomeFeedState> {
  late final _$args = ref.$arg as FeedTab;
  FeedTab get tab => _$args;

  HomeFeedState build(FeedTab tab);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<HomeFeedState, HomeFeedState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HomeFeedState, HomeFeedState>,
              HomeFeedState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Per-region paging controller backed by [getIt]<[PiliRepository]>.

@ProviderFor(CategoryFeedNotifier)
final categoryFeedProvider = CategoryFeedNotifierFamily._();

/// Per-region paging controller backed by [getIt]<[PiliRepository]>.
final class CategoryFeedNotifierProvider
    extends $NotifierProvider<CategoryFeedNotifier, HomeFeedState> {
  /// Per-region paging controller backed by [getIt]<[PiliRepository]>.
  CategoryFeedNotifierProvider._({
    required CategoryFeedNotifierFamily super.from,
    required CategoryFeedKey super.argument,
  }) : super(
         retry: null,
         name: r'categoryFeedProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$categoryFeedNotifierHash();

  @override
  String toString() {
    return r'categoryFeedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CategoryFeedNotifier create() => CategoryFeedNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeFeedState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeFeedState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CategoryFeedNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$categoryFeedNotifierHash() =>
    r'bcfa82f274c721c9aa38112a746b8e3c5a2304ca';

/// Per-region paging controller backed by [getIt]<[PiliRepository]>.

final class CategoryFeedNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CategoryFeedNotifier,
          HomeFeedState,
          HomeFeedState,
          HomeFeedState,
          CategoryFeedKey
        > {
  CategoryFeedNotifierFamily._()
    : super(
        retry: null,
        name: r'categoryFeedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Per-region paging controller backed by [getIt]<[PiliRepository]>.

  CategoryFeedNotifierProvider call(CategoryFeedKey key) =>
      CategoryFeedNotifierProvider._(argument: key, from: this);

  @override
  String toString() => r'categoryFeedProvider';
}

/// Per-region paging controller backed by [getIt]<[PiliRepository]>.

abstract class _$CategoryFeedNotifier extends $Notifier<HomeFeedState> {
  late final _$args = ref.$arg as CategoryFeedKey;
  CategoryFeedKey get key => _$args;

  HomeFeedState build(CategoryFeedKey key);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<HomeFeedState, HomeFeedState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HomeFeedState, HomeFeedState>,
              HomeFeedState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
