import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../providers/auth_providers.dart';
import 'auth_routes.gr.dart';

part 'auth_controller.g.dart';

/// The only account surface the rest of the app is allowed to touch.
///
/// Sign-in is a *global* concern: a like, a favourite, the account centre — all
/// of them fail the same way when there is no session, so they all ask the same
/// question. Callers depend on this interface only; the repository, the QR
/// handshake and the session store stay private to this package.
abstract interface class AuthController {
  /// Current profile snapshot; a guest session when signed out.
  AuthSession get session;

  bool get isLogin;

  /// Guarantees an account before an action runs.
  ///
  /// Returns `true` when the caller may continue. When there is no session it
  /// opens the shared QR page and waits for the scan; a cancelled or failed
  /// attempt resolves `false` and the caller must simply do nothing.
  ///
  /// Concurrent callers share one page: a page that gates several entries at
  /// once (the account centre re-selects on every focus move) must not stack
  /// three QR codes on top of each other.
  Future<bool> ensureSignedIn(BuildContext context);

  /// Drops the session (and every cached account feed with it).
  Future<void> signOut();
}

/// Global auth handle.
///
/// `keepAlive` because the session outlives any page. It deliberately does not
/// watch the session — [session] reads it live — so the instance, and with it
/// the in-flight sign-in attempt, survives a profile change.
@Riverpod(keepAlive: true)
AuthController authController(Ref ref) => _AuthController(ref);

class _AuthController implements AuthController {
  _AuthController(this._ref);

  final Ref _ref;

  /// The page already on screen, if any, so the gate is opened once.
  Future<bool>? _pending;

  @override
  AuthSession get session => _ref.read(authSessionProvider);

  @override
  bool get isLogin => session.isLogin;

  @override
  Future<bool> ensureSignedIn(BuildContext context) {
    if (isLogin) return Future<bool>.value(true);
    return _pending ??= _openSignInPage(context);
  }

  Future<bool> _openSignInPage(BuildContext context) async {
    try {
      if (!context.mounted) return false;
      final bool? result = await context.router.root.push<bool>(
        const TvSignInRoute(),
      );
      // The page pops with its own answer; fall back to the live session so a
      // page dismissed by the system (Back at the root) still counts when the
      // scan had already been confirmed.
      return result ?? _ref.read(authSessionProvider).isLogin;
    } finally {
      _pending = null;
    }
  }

  @override
  Future<void> signOut() => _ref.read(authSessionProvider.notifier).signOut();
}
