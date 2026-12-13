import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_account/pili_tv_account.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_detail/pili_tv_detail.dart';
import 'package:pili_tv_home/pili_tv_home.dart';

/// Content-pane destinations of the shell.
///
/// Each destination is a route of the shell's nested router instead of a
/// widget kept alive in an IndexedStack, so switching sections unmounts the
/// previous one and only the active page is laid out.

/// One region feed. [rid] is part of the path so the route is addressable.
@RoutePage()
class TvCategoryFeedPage extends ConsumerWidget {
  const TvCategoryFeedPage({super.key, @PathParam('rid') required this.rid});

  final int rid;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      TvCategorySection(rid: rid);
}

/// Account centre.
@RoutePage()
class TvMinePage extends StatelessWidget {
  const TvMinePage({super.key});

  @override
  Widget build(BuildContext context) => TvMineSection(
    onOpenVideo: (String bvid) =>
        context.router.root.push(TvDetailRoute(bvid: bvid)),
  );
}

/// Keeps one entry per region id while preserving provider order, so the
/// rail and its nested routes cannot drift apart.
List<CategorySection> dedupeCategorySections(List<CategorySection> sections) {
  final Set<int> seenRids = <int>{};
  return sections
      .where((CategorySection section) => seenRids.add(section.rid))
      .toList(growable: false);
}

/// Name of one region for the active locale.
///
/// The bundled translation wins so an English UI never shows the Chinese
/// region name the data layer carries; a region the catalog does not know yet
/// falls back to the online name, then to a neutral label.
String categoryLabel(Translations t, int rid, {String? name}) {
  final String? localized = switch (rid) {
    13 => t.categories.bangumi,
    168 => t.categories.guochuang,
    1 => t.categories.animation,
    3 => t.categories.music,
    129 => t.categories.dance,
    4 => t.categories.game,
    36 => t.categories.knowledge,
    188 => t.categories.tech,
    160 => t.categories.life,
    211 => t.categories.food,
    119 => t.categories.kichiku,
    155 => t.categories.fashion,
    202 => t.categories.news,
    5 => t.categories.entertainment,
    23 => t.categories.movie,
    11 => t.categories.tv,
    177 => t.categories.documentary,
    181 => t.categories.film,
    _ => null,
  };
  if (localized != null) return localized;
  final String? onlineName = name?.trim();
  if (onlineName != null && onlineName.isNotEmpty) return onlineName;
  return t.common.search;
}
