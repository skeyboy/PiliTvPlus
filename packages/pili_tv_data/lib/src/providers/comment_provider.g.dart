// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Comment page stream for a video, keyed by the numeric `aid` from detail.
///
/// Emits a cached page first, then the fresh network page. `aid <= 0` (offline
/// detail fallback) yields an empty, terminal page without hitting the cache
/// or network. Consumers use `AsyncValue.when`, identical for StreamProvider.
///
/// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
/// cached while the user moves between detail sections.

@ProviderFor(comments)
final commentsProvider = CommentsFamily._();

/// Comment page stream for a video, keyed by the numeric `aid` from detail.
///
/// Emits a cached page first, then the fresh network page. `aid <= 0` (offline
/// detail fallback) yields an empty, terminal page without hitting the cache
/// or network. Consumers use `AsyncValue.when`, identical for StreamProvider.
///
/// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
/// cached while the user moves between detail sections.

final class CommentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<CommentPage>,
          CommentPage,
          Stream<CommentPage>
        >
    with $FutureModifier<CommentPage>, $StreamProvider<CommentPage> {
  /// Comment page stream for a video, keyed by the numeric `aid` from detail.
  ///
  /// Emits a cached page first, then the fresh network page. `aid <= 0` (offline
  /// detail fallback) yields an empty, terminal page without hitting the cache
  /// or network. Consumers use `AsyncValue.when`, identical for StreamProvider.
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
  $StreamProviderElement<CommentPage> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<CommentPage> create(Ref ref) {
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

String _$commentsHash() => r'8e0e2501c4b3d5b5d570f91b9f26a964d59fbefe';

/// Comment page stream for a video, keyed by the numeric `aid` from detail.
///
/// Emits a cached page first, then the fresh network page. `aid <= 0` (offline
/// detail fallback) yields an empty, terminal page without hitting the cache
/// or network. Consumers use `AsyncValue.when`, identical for StreamProvider.
///
/// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
/// cached while the user moves between detail sections.

final class CommentsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<CommentPage>, int> {
  CommentsFamily._()
    : super(
        retry: null,
        name: r'commentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Comment page stream for a video, keyed by the numeric `aid` from detail.
  ///
  /// Emits a cached page first, then the fresh network page. `aid <= 0` (offline
  /// detail fallback) yields an empty, terminal page without hitting the cache
  /// or network. Consumers use `AsyncValue.when`, identical for StreamProvider.
  ///
  /// `keepAlive` preserves the previous non-autoDispose behaviour: the page stays
  /// cached while the user moves between detail sections.

  CommentsProvider call(int aid) =>
      CommentsProvider._(argument: aid, from: this);

  @override
  String toString() => r'commentsProvider';
}
