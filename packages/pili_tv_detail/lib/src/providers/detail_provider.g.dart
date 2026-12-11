// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Cached detail payload for a single bvid, loaded from the repository
/// registered in the shared get_it container by `configureDataDependencies()`.
///
/// [keepAlive] preserves the previous non-autoDispose behaviour so switching
/// between nested detail sections never re-fetches the payload.

@ProviderFor(detail)
final detailProvider = DetailFamily._();

/// Cached detail payload for a single bvid, loaded from the repository
/// registered in the shared get_it container by `configureDataDependencies()`.
///
/// [keepAlive] preserves the previous non-autoDispose behaviour so switching
/// between nested detail sections never re-fetches the payload.

final class DetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<VideoDetailModel>,
          VideoDetailModel,
          FutureOr<VideoDetailModel>
        >
    with $FutureModifier<VideoDetailModel>, $FutureProvider<VideoDetailModel> {
  /// Cached detail payload for a single bvid, loaded from the repository
  /// registered in the shared get_it container by `configureDataDependencies()`.
  ///
  /// [keepAlive] preserves the previous non-autoDispose behaviour so switching
  /// between nested detail sections never re-fetches the payload.
  DetailProvider._({
    required DetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'detailProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$detailHash();

  @override
  String toString() {
    return r'detailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<VideoDetailModel> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<VideoDetailModel> create(Ref ref) {
    final argument = this.argument as String;
    return detail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$detailHash() => r'fd219a005672616b3b130a9960724c3c9acdaff9';

/// Cached detail payload for a single bvid, loaded from the repository
/// registered in the shared get_it container by `configureDataDependencies()`.
///
/// [keepAlive] preserves the previous non-autoDispose behaviour so switching
/// between nested detail sections never re-fetches the payload.

final class DetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<VideoDetailModel>, String> {
  DetailFamily._()
    : super(
        retry: null,
        name: r'detailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Cached detail payload for a single bvid, loaded from the repository
  /// registered in the shared get_it container by `configureDataDependencies()`.
  ///
  /// [keepAlive] preserves the previous non-autoDispose behaviour so switching
  /// between nested detail sections never re-fetches the payload.

  DetailProvider call(String bvid) =>
      DetailProvider._(argument: bvid, from: this);

  @override
  String toString() => r'detailProvider';
}
