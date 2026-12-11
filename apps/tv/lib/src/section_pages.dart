import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_account/pili_tv_account.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_home/pili_tv_home.dart';

/// Content-pane destinations of the shell.
///
/// Each destination is a route of the shell's nested router instead of a
/// widget kept alive in an IndexedStack, so switching sections unmounts the
/// previous one and only the active page is laid out.

/// Home feed (top choice rail + video grid).
@RoutePage()
class TvHomeFeedPage extends StatelessWidget {
  const TvHomeFeedPage({super.key});

  @override
  Widget build(BuildContext context) => const TvHomeSection();
}

/// One region feed. [rid] is part of the path so the route is addressable.
@RoutePage()
class TvCategoryFeedPage extends ConsumerWidget {
  const TvCategoryFeedPage({super.key, @PathParam('rid') required this.rid});

  final int rid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<CategorySection> sections = dedupeCategorySections(
      ref.watch(categorySectionsProvider).value ?? const <CategorySection>[],
    );
    String? onlineName;
    for (final CategorySection section in sections) {
      if (section.rid == rid && section.name.trim().isNotEmpty) {
        onlineName = section.name;
        break;
      }
    }
    return TvCategorySection(
      rid: rid,
      title: categoryLabel(Translations.of(context), rid, name: onlineName),
    );
  }
}

/// Account centre.
@RoutePage()
class TvMinePage extends StatelessWidget {
  const TvMinePage({super.key});

  @override
  Widget build(BuildContext context) => const TvMineSection();
}

/// Keeps one entry per region id while preserving provider order, so the
/// rail and its nested routes cannot drift apart.
List<CategorySection> dedupeCategorySections(List<CategorySection> sections) {
  final Set<int> seenRids = <int>{};
  return sections
      .where((CategorySection section) => seenRids.add(section.rid))
      .toList(growable: false);
}

/// Online section name wins; fall back to the bundled translation when the
/// provider has no usable name for [rid].
String categoryLabel(Translations t, int rid, {String? name}) {
  final String? onlineName = name?.trim();
  if (onlineName != null && onlineName.isNotEmpty) return onlineName;
  return switch (rid) {
    13 => t.categories.bangumi,
    168 => t.categories.guochuang,
    1 => t.categories.animation,
    23 => t.categories.movie,
    11 => t.categories.tv,
    177 => t.categories.documentary,
    4 => t.categories.game,
    36 => t.categories.knowledge,
    _ => t.common.search,
  };
}
