library;

import 'package:auto_route/auto_route.dart';

import 'detail_routes.gr.dart';

/// Detail feature router. Its generated route table is exported as
/// [detailRoutes] and merged into the application router.
@AutoRouterConfig()
class DetailRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => detailRoutes;
}

/// Detail feature routes, to be merged into the application router.
final List<AutoRoute> detailRoutes = <AutoRoute>[
  AutoRoute(path: '/video/:bvid', page: TvDetailRoute.page),
];
