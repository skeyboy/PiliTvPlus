// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Global auth handle.
///
/// `keepAlive` because the session outlives any page; it watches the session so
/// a rebuild happens exactly when the profile changes.

@ProviderFor(authController)
final authControllerProvider = AuthControllerProvider._();

/// Global auth handle.
///
/// `keepAlive` because the session outlives any page; it watches the session so
/// a rebuild happens exactly when the profile changes.

final class AuthControllerProvider
    extends $FunctionalProvider<AuthController, AuthController, AuthController>
    with $Provider<AuthController> {
  /// Global auth handle.
  ///
  /// `keepAlive` because the session outlives any page; it watches the session so
  /// a rebuild happens exactly when the profile changes.
  AuthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authControllerHash();

  @$internal
  @override
  $ProviderElement<AuthController> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthController create(Ref ref) {
    return authController(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthController>(value),
    );
  }
}

String _$authControllerHash() => r'7f9e33b5c98bc2ffec1b8ccbfa31ea77e8107360';
