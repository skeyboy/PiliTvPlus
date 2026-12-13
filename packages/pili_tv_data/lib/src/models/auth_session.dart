import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_session.freezed.dart';
part 'auth_session.g.dart';

/// Persisted account session: the identity shown in the UI plus the cookie
/// jar that has to be replayed on every authenticated request.
@freezed
abstract class AuthSession with _$AuthSession {
  const factory AuthSession({
    @Default(false) bool isLogin,
    @Default(0) int mid,
    @Default('') String uname,
    @Default('') String face,
    @Default(0) int level,
    @Default(0) int experience,
    @Default(0) int currentExp,
    @Default(0) int nextExp,
    @Default(0) int isSeniorMember,

    /// Coin balance mirrored from `/x/web-interface/nav`.
    @Default(0) double money,

    /// `0` for a regular account, `1` while a VIP subscription is active.
    @Default(0) int vipStatus,

    /// `1` for an annual VIP, `2` for a monthly one; `0` when not a VIP.
    @Default(0) int vipType,
    @Default(<String, String>{}) Map<String, String> cookies,
  }) = _AuthSession;

  factory AuthSession.fromJson(Map<String, Object?> json) =>
      _$AuthSessionFromJson(json);
}

/// Convenience accessors used by the network and UI layers.
extension AuthSessionX on AuthSession {
  static const AuthSession guest = AuthSession();

  /// `SESSDATA` — the value that authenticates every web request.
  String get sessData => cookies['SESSDATA'] ?? '';

  /// `bili_jct` — CSRF token required by write endpoints.
  String get biliJct => cookies['bili_jct'] ?? '';

  /// Value for a `Cookie` header, or an empty string when signed out.
  String get cookieHeader => cookies.entries
      .where((MapEntry<String, String> e) => e.value.isNotEmpty)
      .map((MapEntry<String, String> e) => '${e.key}=${e.value}')
      .join('; ');
}
