library;

import 'package:auto_route/auto_route.dart';

import 'home_routes.gr.dart';

/// Home feature router. Its generated route table is exported as [homeRoutes]
/// and merged into the application router.
@AutoRouterConfig()
class HomeRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => homeRoutes;
}

/// Home feature routes, to be merged into the application router.
final List<AutoRoute> homeRoutes = <AutoRoute>[
  AutoRoute(path: '/home', page: TvHomeRoute.page),
];
