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
///
/// The detail page is a full-screen root route: the shell sidebar must not
/// stay mounted beside it. Its section pages still live in the nested stack
/// owned by [TvDetailPage].
final List<AutoRoute> detailRoutes = <AutoRoute>[
  AutoRoute(
    path: '/video/:bvid',
    page: TvDetailRoute.page,
    children: <AutoRoute>[
      AutoRoute(path: '', page: TvDetailOverviewRoute.page, initial: true),
      AutoRoute(path: 'episodes', page: TvDetailEpisodesRoute.page),
      AutoRoute(path: 'related', page: TvDetailRelatedRoute.page),
      AutoRoute(path: 'fullscreen', page: TvDetailFullscreenRoute.page),
    ],
  ),
];
