// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Account session shown by the "Mine" header.
///
/// Backed by [getIt]<[AuthRepository]> so every package sees the same cookies
/// and identity; the notifier only mirrors the repository state.
///
/// `keepAlive` keeps the session alive for the whole app run; signing out is an
/// explicit action, not a side effect of navigating away.

@ProviderFor(AuthSessionNotifier)
final authSessionProvider = AuthSessionNotifierProvider._();

/// Account session shown by the "Mine" header.
///
/// Backed by [getIt]<[AuthRepository]> so every package sees the same cookies
/// and identity; the notifier only mirrors the repository state.
///
/// `keepAlive` keeps the session alive for the whole app run; signing out is an
/// explicit action, not a side effect of navigating away.
final class AuthSessionNotifierProvider
    extends $NotifierProvider<AuthSessionNotifier, AuthSession> {
  /// Account session shown by the "Mine" header.
  ///
  /// Backed by [getIt]<[AuthRepository]> so every package sees the same cookies
  /// and identity; the notifier only mirrors the repository state.
  ///
  /// `keepAlive` keeps the session alive for the whole app run; signing out is an
  /// explicit action, not a side effect of navigating away.
  AuthSessionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authSessionNotifierHash();

  @$internal
  @override
  AuthSessionNotifier create() => AuthSessionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthSession value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthSession>(value),
    );
  }
}

String _$authSessionNotifierHash() =>
    r'6afc8555aff208372f67eeead36bacdacb5f0d38';

/// Account session shown by the "Mine" header.
///
/// Backed by [getIt]<[AuthRepository]> so every package sees the same cookies
/// and identity; the notifier only mirrors the repository state.
///
/// `keepAlive` keeps the session alive for the whole app run; signing out is an
/// explicit action, not a side effect of navigating away.

abstract class _$AuthSessionNotifier extends $Notifier<AuthSession> {
  AuthSession build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AuthSession, AuthSession>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthSession, AuthSession>,
              AuthSession,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// QR sign-in controller: creates the handshake and polls it every 2 seconds.
///
/// `keepAlive` holds the handshake while the panel is open; the timer itself is
/// cancelled on dispose/cancel so a closed panel never keeps polling.

@ProviderFor(LoginQrNotifier)
final loginQrProvider = LoginQrNotifierProvider._();

/// QR sign-in controller: creates the handshake and polls it every 2 seconds.
///
/// `keepAlive` holds the handshake while the panel is open; the timer itself is
/// cancelled on dispose/cancel so a closed panel never keeps polling.
final class LoginQrNotifierProvider
    extends $NotifierProvider<LoginQrNotifier, LoginQrState> {
  /// QR sign-in controller: creates the handshake and polls it every 2 seconds.
  ///
  /// `keepAlive` holds the handshake while the panel is open; the timer itself is
  /// cancelled on dispose/cancel so a closed panel never keeps polling.
  LoginQrNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginQrProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginQrNotifierHash();

  @$internal
  @override
  LoginQrNotifier create() => LoginQrNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginQrState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoginQrState>(value),
    );
  }
}

String _$loginQrNotifierHash() => r'd07ef05156fabe8b8a5e78202e50323200e767df';

/// QR sign-in controller: creates the handshake and polls it every 2 seconds.
///
/// `keepAlive` holds the handshake while the panel is open; the timer itself is
/// cancelled on dispose/cancel so a closed panel never keeps polling.

abstract class _$LoginQrNotifier extends $Notifier<LoginQrState> {
  LoginQrState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LoginQrState, LoginQrState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LoginQrState, LoginQrState>,
              LoginQrState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
