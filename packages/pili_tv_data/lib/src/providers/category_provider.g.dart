// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Sidebar sections for the TV shell.
///
/// Online-first with a built-in core-region fallback; the repository never
/// throws, so watchers only need to handle the `AsyncValue` loading state.
///
/// [keepAlive] keeps the sections cached across shell rebuilds, matching the
/// previous non-autoDispose provider.

@ProviderFor(categorySections)
final categorySectionsProvider = CategorySectionsProvider._();

/// Sidebar sections for the TV shell.
///
/// Online-first with a built-in core-region fallback; the repository never
/// throws, so watchers only need to handle the `AsyncValue` loading state.
///
/// [keepAlive] keeps the sections cached across shell rebuilds, matching the
/// previous non-autoDispose provider.

final class CategorySectionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CategorySection>>,
          List<CategorySection>,
          FutureOr<List<CategorySection>>
        >
    with
        $FutureModifier<List<CategorySection>>,
        $FutureProvider<List<CategorySection>> {
  /// Sidebar sections for the TV shell.
  ///
  /// Online-first with a built-in core-region fallback; the repository never
  /// throws, so watchers only need to handle the `AsyncValue` loading state.
  ///
  /// [keepAlive] keeps the sections cached across shell rebuilds, matching the
  /// previous non-autoDispose provider.
  CategorySectionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categorySectionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categorySectionsHash();

  @$internal
  @override
  $FutureProviderElement<List<CategorySection>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CategorySection>> create(Ref ref) {
    return categorySections(ref);
  }
}

String _$categorySectionsHash() => r'e049d8c5f3777e685de2fea9f1e7a250bffa85a1';
