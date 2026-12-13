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
      // The overview hosts the right-hand tab router; its two panes are real
      // child routes so remote tab changes keep auto_route state/history.
      AutoRoute(
        path: '',
        page: TvDetailOverviewRoute.page,
        initial: true,
        children: <AutoRoute>[
          // Episode list comes first so a video in a UP-owner collection
          // lands on its season. The tab rail mirrors this order: season,
          // related, comments.
          AutoRoute(
            path: 'season',
            page: TvDetailSeasonRoute.page,
            initial: true,
          ),
          AutoRoute(path: 'related', page: TvDetailRelatedRoute.page),
          AutoRoute(path: 'comments', page: TvDetailCommentsRoute.page),
        ],
      ),
      AutoRoute(path: 'episodes', page: TvDetailEpisodesRoute.page),
      AutoRoute(path: 'fullscreen', page: TvDetailFullscreenRoute.page),
    ],
  ),
];
