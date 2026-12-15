import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/category_section.dart';
import '../models/category_subcategory.dart';
import '../repositories/pili_repository.dart';

part 'category_provider.g.dart';

/// Sidebar sections for the TV shell.
///
/// Online-first with a built-in core-region fallback; the repository never
/// throws, so watchers only need to handle the `AsyncValue` loading state.
///
/// [keepAlive] keeps the sections cached across shell rebuilds, matching the
/// previous non-autoDispose provider.
@Riverpod(keepAlive: true)
Future<List<CategorySection>> categorySections(Ref ref) async {
  return getIt<PiliRepository>().loadCategories();
}

/// Second-level regions present in one top-level region's recent uploads.
///
/// Emits the cached sub-category list first, then the freshly derived list.
/// [keepAlive] matches the sidebar provider: switching sub-tabs must not
/// refetch the same 50 archives just to rebuild the rail.
@Riverpod(keepAlive: true)
Stream<List<CategorySubcategory>> subCategories(Ref ref, int rid) {
  return getIt<PiliRepository>().watchSubCategories(rid);
}
