import 'package:injectable/injectable.dart';

import '../api/pili_api.dart';
import '../auth/auth_session_store.dart';
import '../auth/session_cookies.dart';
import '../models/auth_session.dart';
import '../models/login_poll_data.dart';
import '../models/login_poll_response.dart';
import '../models/login_qr_data.dart';
import '../models/login_qr_response.dart';
import '../models/nav_data.dart';
import '../models/nav_response.dart';
import '../models/nav_stat.dart';
import '../models/nav_stat_response.dart';

/// Outcome of one QR login poll.
enum LoginPollStatus {
  /// The user confirmed on their phone and the cookies are now valid.
  success,

  /// The QR code has not been scanned yet.
  waiting,

  /// Scanned, but the user has not tapped confirm.
  scanned,

  /// The QR code expired; a new one has to be generated.
  expired,

  /// Network or protocol failure.
  failed,
}

/// Result of [AuthRepository.pollLogin].
class LoginPollOutcome {
  const LoginPollOutcome(this.status, {this.session});

  final LoginPollStatus status;
  final AuthSession? session;
}

/// QR-code based account login plus session persistence.
abstract class AuthRepository {
  /// In-memory session, restored from disk at startup.
  AuthSession get session;

  /// Loads the persisted session and refreshes the profile when online.
  Future<AuthSession> restore();

  /// Following / follower / dynamic counters, or `null` when signed out or
  /// when the counter endpoint fails (never throws).
  Future<NavStat?> loadStat();

  /// Creates a fresh QR handshake, or `null` when the endpoint refuses.
  Future<LoginQrData?> createLoginQr();

  /// Polls an existing handshake once.
  Future<LoginPollOutcome> pollLogin(String qrcodeKey);

  /// Drops the persisted session.
  Future<AuthSession> signOut();
}

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._api, this._store, this._cookies);

  final PiliApi _api;
  final AuthSessionStore _store;
  final SessionCookies _cookies;

  AuthSession _session = AuthSessionX.guest;

  @override
  AuthSession get session => _session;

  @override
  Future<AuthSession> restore() async {
    final AuthSession stored = await _store.read();
    if (!stored.isLogin || stored.cookies.isEmpty) {
      _session = AuthSessionX.guest;
      _cookies.clear();
      return _session;
    }
    _session = stored;
    _cookies.update(stored.cookieHeader);
    final AuthSession? refreshed = await _refreshProfile(stored);
    if (refreshed != null) {
      _session = refreshed;
      await _store.write(refreshed);
    }
    return _session;
  }

  @override
  Future<NavStat?> loadStat() async {
    if (!_session.isLogin) {
      return null;
    }
    try {
      final NavStatResponse response = await _api.navStat();
      if (response.code != 0) {
        return null;
      }
      return response.data;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<LoginQrData?> createLoginQr() async {
    try {
      final LoginQrResponse response = await _api.loginQrGenerate();
      if (response.code != 0) {
        return null;
      }
      return response.data;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<LoginPollOutcome> pollLogin(String qrcodeKey) async {
    try {
      final LoginPollResponse response = await _api.loginQrPoll(
        qrcodeKey: qrcodeKey,
      );
      final LoginPollData? data = response.data;
      if (data == null) {
        return const LoginPollOutcome(LoginPollStatus.failed);
      }
      switch (data.code) {
        case 0:
          final Map<String, String> cookies = _parseCookies(data.url);
          if (cookies.isEmpty) {
            return const LoginPollOutcome(LoginPollStatus.failed);
          }
          AuthSession session = AuthSession(
            isLogin: true,
            mid: int.tryParse(cookies['DedeUserID'] ?? '') ?? 0,
            cookies: cookies,
          );
          _cookies.update(session.cookieHeader);
          final AuthSession? refreshed = await _refreshProfile(session);
          if (refreshed != null) {
            session = refreshed;
          }
          _session = session;
          await _store.write(session);
          return LoginPollOutcome(LoginPollStatus.success, session: session);
        case 86101:
          return const LoginPollOutcome(LoginPollStatus.waiting);
        case 86090:
          return const LoginPollOutcome(LoginPollStatus.scanned);
        case 86038:
          return const LoginPollOutcome(LoginPollStatus.expired);
        default:
          return const LoginPollOutcome(LoginPollStatus.failed);
      }
    } catch (_) {
      return const LoginPollOutcome(LoginPollStatus.failed);
    }
  }

  @override
  Future<AuthSession> signOut() async {
    await _store.clear();
    _cookies.clear();
    _session = AuthSessionX.guest;
    return _session;
  }

  /// Reads display fields from `/x/web-interface/nav`.
  Future<AuthSession?> _refreshProfile(AuthSession session) async {
    try {
      final NavResponse response = await _api.nav();
      final NavData? data = response.data;
      if (response.code != 0 || data == null || !data.isLogin) {
        return null;
      }
      return session.copyWith(
        isLogin: true,
        mid: data.mid == 0 ? session.mid : data.mid,
        uname: data.uname,
        face: data.face.trim().isEmpty ? session.face : _secureUrl(data.face),
        level: data.level,
        experience: data.experience,
        money: data.money,
        vipStatus: data.vipStatus,
      );
    } catch (_) {
      return null;
    }
  }

  /// Extracts the session cookies from the redirect URL returned on success.
  Map<String, String> _parseCookies(String url) {
    if (url.trim().isEmpty) {
      return const <String, String>{};
    }
    try {
      final Map<String, String> query = Uri.parse(url).queryParameters;
      final Map<String, String> cookies = <String, String>{};
      for (final MapEntry<String, String> entry in query.entries) {
        if (entry.key == 'gourl' || entry.value.isEmpty) {
          continue;
        }
        cookies[entry.key] = entry.value;
      }
      return cookies;
    } catch (_) {
      return const <String, String>{};
    }
  }
}

/// Bilibili avatar hosts still answer over plain HTTP, which Android blocks.
String _secureUrl(String url) =>
    url.startsWith('http://') ? 'https://${url.substring(7)}' : url;
