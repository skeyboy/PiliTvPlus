// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Detail payload stream for a single bvid, loaded from the cache-aware
/// repository registered by `configureDataDependencies()`.
///
/// Emits the cached detail first and then the fresh network detail, so the page
/// renders instantly on a cold start and updates in place. The UI consumes an
/// `AsyncValue` via `when`, which is identical for a StreamProvider.
///
/// [keepAlive] preserves the previous non-autoDispose behaviour so switching
/// between nested detail sections never re-subscribes unnecessarily.

@ProviderFor(detail)
final detailProvider = DetailFamily._();

/// Detail payload stream for a single bvid, loaded from the cache-aware
/// repository registered by `configureDataDependencies()`.
///
/// Emits the cached detail first and then the fresh network detail, so the page
/// renders instantly on a cold start and updates in place. The UI consumes an
/// `AsyncValue` via `when`, which is identical for a StreamProvider.
///
/// [keepAlive] preserves the previous non-autoDispose behaviour so switching
/// between nested detail sections never re-subscribes unnecessarily.

final class DetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<VideoDetailModel>,
          VideoDetailModel,
          Stream<VideoDetailModel>
        >
    with $FutureModifier<VideoDetailModel>, $StreamProvider<VideoDetailModel> {
  /// Detail payload stream for a single bvid, loaded from the cache-aware
  /// repository registered by `configureDataDependencies()`.
  ///
  /// Emits the cached detail first and then the fresh network detail, so the page
  /// renders instantly on a cold start and updates in place. The UI consumes an
  /// `AsyncValue` via `when`, which is identical for a StreamProvider.
  ///
  /// [keepAlive] preserves the previous non-autoDispose behaviour so switching
  /// between nested detail sections never re-subscribes unnecessarily.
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
  $StreamProviderElement<VideoDetailModel> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<VideoDetailModel> create(Ref ref) {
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

String _$detailHash() => r'56d98f27488ee45a424cef4c081c89e6dfafb1e5';

/// Detail payload stream for a single bvid, loaded from the cache-aware
/// repository registered by `configureDataDependencies()`.
///
/// Emits the cached detail first and then the fresh network detail, so the page
/// renders instantly on a cold start and updates in place. The UI consumes an
/// `AsyncValue` via `when`, which is identical for a StreamProvider.
///
/// [keepAlive] preserves the previous non-autoDispose behaviour so switching
/// between nested detail sections never re-subscribes unnecessarily.

final class DetailFamily extends $Family
    with $FunctionalFamilyOverride<Stream<VideoDetailModel>, String> {
  DetailFamily._()
    : super(
        retry: null,
        name: r'detailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Detail payload stream for a single bvid, loaded from the cache-aware
  /// repository registered by `configureDataDependencies()`.
  ///
  /// Emits the cached detail first and then the fresh network detail, so the page
  /// renders instantly on a cold start and updates in place. The UI consumes an
  /// `AsyncValue` via `when`, which is identical for a StreamProvider.
  ///
  /// [keepAlive] preserves the previous non-autoDispose behaviour so switching
  /// between nested detail sections never re-subscribes unnecessarily.

  DetailProvider call(String bvid) =>
      DetailProvider._(argument: bvid, from: this);

  @override
  String toString() => r'detailProvider';
}
