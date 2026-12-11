// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Comment page for a video, keyed by the numeric `aid` from video detail.
///
/// The repository never throws; watchers only need to handle the `AsyncValue`
/// loading state. `aid <= 0` (offline detail fallback) yields an empty,
/// terminal page without hitting the network.
///
/// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
/// cached while the user moves between detail sections.

@ProviderFor(comments)
final commentsProvider = CommentsFamily._();

/// Comment page for a video, keyed by the numeric `aid` from video detail.
///
/// The repository never throws; watchers only need to handle the `AsyncValue`
/// loading state. `aid <= 0` (offline detail fallback) yields an empty,
/// terminal page without hitting the network.
///
/// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
/// cached while the user moves between detail sections.

final class CommentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<CommentPage>,
          CommentPage,
          FutureOr<CommentPage>
        >
    with $FutureModifier<CommentPage>, $FutureProvider<CommentPage> {
  /// Comment page for a video, keyed by the numeric `aid` from video detail.
  ///
  /// The repository never throws; watchers only need to handle the `AsyncValue`
  /// loading state. `aid <= 0` (offline detail fallback) yields an empty,
  /// terminal page without hitting the network.
  ///
  /// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
  /// cached while the user moves between detail sections.
  CommentsProvider._({
    required CommentsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'commentsProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$commentsHash();

  @override
  String toString() {
    return r'commentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CommentPage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CommentPage> create(Ref ref) {
    final argument = this.argument as int;
    return comments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CommentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$commentsHash() => r'e00f224ed8974af17c6fc7f8aef389515b41524c';

/// Comment page for a video, keyed by the numeric `aid` from video detail.
///
/// The repository never throws; watchers only need to handle the `AsyncValue`
/// loading state. `aid <= 0` (offline detail fallback) yields an empty,
/// terminal page without hitting the network.
///
/// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
/// cached while the user moves between detail sections.

final class CommentsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CommentPage>, int> {
  CommentsFamily._()
    : super(
        retry: null,
        name: r'commentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Comment page for a video, keyed by the numeric `aid` from video detail.
  ///
  /// The repository never throws; watchers only need to handle the `AsyncValue`
  /// loading state. `aid <= 0` (offline detail fallback) yields an empty,
  /// terminal page without hitting the network.
  ///
  /// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
  /// cached while the user moves between detail sections.

  CommentsProvider call(int aid) =>
      CommentsProvider._(argument: aid, from: this);

  @override
  String toString() => r'commentsProvider';
}
