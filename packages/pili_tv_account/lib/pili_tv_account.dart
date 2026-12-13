/// TV account centre: the global sign-in flow, the account header and the
/// library destinations behind the "Mine" page.
///
/// The public surface is deliberately narrow: [AuthController] is the only way
/// in, and the QR page plus its route table are exported so the application
/// router can mount them. Repositories, providers and the cookie jar stay
/// private to this package.
library;

export 'src/auth/auth_controller.dart'
    show AuthController, authControllerProvider;
export 'src/auth/auth_labels.dart';
export 'src/auth/auth_routes.dart' show authRoutes;
export 'src/auth/tv_sign_in_page.dart';
export 'src/providers/auth_providers.dart';
export 'src/providers/nav_stat_provider.dart';
export 'src/providers/user_library_provider.dart';
export 'src/tv_mine_section.dart';
