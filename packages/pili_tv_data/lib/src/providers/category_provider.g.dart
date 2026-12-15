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

/// Second-level regions present in one top-level region's recent uploads.
///
/// Emits the cached sub-category list first, then the freshly derived list.
/// [keepAlive] matches the sidebar provider: switching sub-tabs must not
/// refetch the same 50 archives just to rebuild the rail.

@ProviderFor(subCategories)
final subCategoriesProvider = SubCategoriesFamily._();

/// Second-level regions present in one top-level region's recent uploads.
///
/// Emits the cached sub-category list first, then the freshly derived list.
/// [keepAlive] matches the sidebar provider: switching sub-tabs must not
/// refetch the same 50 archives just to rebuild the rail.

final class SubCategoriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CategorySubcategory>>,
          List<CategorySubcategory>,
          Stream<List<CategorySubcategory>>
        >
    with
        $FutureModifier<List<CategorySubcategory>>,
        $StreamProvider<List<CategorySubcategory>> {
  /// Second-level regions present in one top-level region's recent uploads.
  ///
  /// Emits the cached sub-category list first, then the freshly derived list.
  /// [keepAlive] matches the sidebar provider: switching sub-tabs must not
  /// refetch the same 50 archives just to rebuild the rail.
  SubCategoriesProvider._({
    required SubCategoriesFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'subCategoriesProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$subCategoriesHash();

  @override
  String toString() {
    return r'subCategoriesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<CategorySubcategory>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CategorySubcategory>> create(Ref ref) {
    final argument = this.argument as int;
    return subCategories(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SubCategoriesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$subCategoriesHash() => r'38ebfaae2437df9ed2b487f706e9ef4679022915';

/// Second-level regions present in one top-level region's recent uploads.
///
/// Emits the cached sub-category list first, then the freshly derived list.
/// [keepAlive] matches the sidebar provider: switching sub-tabs must not
/// refetch the same 50 archives just to rebuild the rail.

final class SubCategoriesFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<CategorySubcategory>>, int> {
  SubCategoriesFamily._()
    : super(
        retry: null,
        name: r'subCategoriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Second-level regions present in one top-level region's recent uploads.
  ///
  /// Emits the cached sub-category list first, then the freshly derived list.
  /// [keepAlive] matches the sidebar provider: switching sub-tabs must not
  /// refetch the same 50 archives just to rebuild the rail.

  SubCategoriesProvider call(int rid) =>
      SubCategoriesProvider._(argument: rid, from: this);

  @override
  String toString() => r'subCategoriesProvider';
}
