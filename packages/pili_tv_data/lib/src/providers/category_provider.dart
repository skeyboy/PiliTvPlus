import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/category_section.dart';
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
