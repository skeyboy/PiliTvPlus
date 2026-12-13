library;

import 'package:auto_route/auto_route.dart';

import 'auth_routes.gr.dart';

/// Account feature router; merged into the application router.
@AutoRouterConfig()
class AuthRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => authRoutes;
}

/// Account feature routes.
///
/// Sign-in is a **root** page, not a shell tab: any action that needs an
/// account can push it and await the result, and the shell never has to know
/// which page asked for it.
final List<AutoRoute> authRoutes = <AutoRoute>[
  AutoRoute(path: '/sign-in', page: TvSignInRoute.page, fullscreenDialog: true),
];
