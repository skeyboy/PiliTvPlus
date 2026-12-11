// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nav_stat_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Following / follower / dynamic counters of the signed-in account.
///
/// Watches [authSessionProvider], so signing in or out re-fetches the counters
/// (and drops straight back to `null` for a guest) without an explicit refresh.
/// The repository never throws: a failure surfaces as `null` and the Mine page
/// renders its `-` placeholder.

@ProviderFor(navStat)
final navStatProvider = NavStatProvider._();

/// Following / follower / dynamic counters of the signed-in account.
///
/// Watches [authSessionProvider], so signing in or out re-fetches the counters
/// (and drops straight back to `null` for a guest) without an explicit refresh.
/// The repository never throws: a failure surfaces as `null` and the Mine page
/// renders its `-` placeholder.

final class NavStatProvider
    extends
        $FunctionalProvider<AsyncValue<NavStat?>, NavStat?, FutureOr<NavStat?>>
    with $FutureModifier<NavStat?>, $FutureProvider<NavStat?> {
  /// Following / follower / dynamic counters of the signed-in account.
  ///
  /// Watches [authSessionProvider], so signing in or out re-fetches the counters
  /// (and drops straight back to `null` for a guest) without an explicit refresh.
  /// The repository never throws: a failure surfaces as `null` and the Mine page
  /// renders its `-` placeholder.
  NavStatProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'navStatProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$navStatHash();

  @$internal
  @override
  $FutureProviderElement<NavStat?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<NavStat?> create(Ref ref) {
    return navStat(ref);
  }
}

String _$navStatHash() => r'cecb040eef2037d5d7bbeeecf2bb77ede9433d7a';
