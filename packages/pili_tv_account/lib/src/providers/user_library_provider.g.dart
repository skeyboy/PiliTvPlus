// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_library_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Created favourites folders of the signed-in account.
///
/// A guest gets an empty list without a request; the UI turns that into a
/// sign-in hint rather than an error.

@ProviderFor(favFolders)
final favFoldersProvider = FavFoldersProvider._();

/// Created favourites folders of the signed-in account.
///
/// A guest gets an empty list without a request; the UI turns that into a
/// sign-in hint rather than an error.

final class FavFoldersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<UserFolder>>,
          List<UserFolder>,
          FutureOr<List<UserFolder>>
        >
    with $FutureModifier<List<UserFolder>>, $FutureProvider<List<UserFolder>> {
  /// Created favourites folders of the signed-in account.
  ///
  /// A guest gets an empty list without a request; the UI turns that into a
  /// sign-in hint rather than an error.
  FavFoldersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favFoldersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favFoldersHash();

  @$internal
  @override
  $FutureProviderElement<List<UserFolder>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<UserFolder>> create(Ref ref) {
    return favFolders(ref);
  }
}

String _$favFoldersHash() => r'2d6d68eff2100295ea2dfa84f3d676d9723e0b74';

/// Paged videos of one favourites folder, the watch-later list or history.

@ProviderFor(UserFeed)
final userFeedProvider = UserFeedFamily._();

/// Paged videos of one favourites folder, the watch-later list or history.
final class UserFeedProvider
    extends $NotifierProvider<UserFeed, UserFeedState> {
  /// Paged videos of one favourites folder, the watch-later list or history.
  UserFeedProvider._({
    required UserFeedFamily super.from,
    required UserFeedKey super.argument,
  }) : super(
         retry: null,
         name: r'userFeedProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userFeedHash();

  @override
  String toString() {
    return r'userFeedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  UserFeed create() => UserFeed();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserFeedState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserFeedState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is UserFeedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userFeedHash() => r'1f8e9da70b8b454b3b58c8905a783286bc4348cc';

/// Paged videos of one favourites folder, the watch-later list or history.

final class UserFeedFamily extends $Family
    with
        $ClassFamilyOverride<
          UserFeed,
          UserFeedState,
          UserFeedState,
          UserFeedState,
          UserFeedKey
        > {
  UserFeedFamily._()
    : super(
        retry: null,
        name: r'userFeedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Paged videos of one favourites folder, the watch-later list or history.

  UserFeedProvider call(UserFeedKey key) =>
      UserFeedProvider._(argument: key, from: this);

  @override
  String toString() => r'userFeedProvider';
}

/// Paged videos of one favourites folder, the watch-later list or history.

abstract class _$UserFeed extends $Notifier<UserFeedState> {
  late final _$args = ref.$arg as UserFeedKey;
  UserFeedKey get key => _$args;

  UserFeedState build(UserFeedKey key);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<UserFeedState, UserFeedState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<UserFeedState, UserFeedState>,
              UserFeedState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
