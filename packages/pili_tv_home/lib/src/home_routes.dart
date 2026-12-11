library;

import 'package:auto_route/auto_route.dart';

import 'home_routes.gr.dart';

/// Home feature router. Its generated route table is exported as [homeRoutes]
/// and merged into the application router's shell children.
@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class HomeRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => homeRoutes;
}

/// Home routes, to be merged under the shell's nested router.
///
/// The choice rail is the shell page; the four feeds are its children so tab
/// changes are router operations. The first child uses an empty path, making
/// `/home` the recommendation feed while the others stay directly addressable.
final List<AutoRoute> homeRoutes = <AutoRoute>[
  AutoRoute(
    path: 'home',
    page: TvHomeRoute.page,
    initial: true,
    children: <AutoRoute>[
      AutoRoute(path: '', page: TvHomeRecommendRoute.page, initial: true),
      AutoRoute(path: 'popular', page: TvHomePopularRoute.page),
      AutoRoute(path: 'ranking', page: TvHomeRankingRoute.page),
      AutoRoute(path: 'bangumi', page: TvHomeBangumiRoute.page),
    ],
  ),
];
