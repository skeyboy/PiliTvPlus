import 'package:injectable/injectable.dart';

import '../api/pili_api.dart';
import '../auth/auth_session_store.dart';
import '../auth/login_ticket.dart';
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

/// Result of refreshing a profile against `/x/web-interface/nav`.
///
/// [invalid] is only set when the endpoint explicitly reports a signed-out
/// account. A network failure keeps the cached session instead of logging a
/// user out because the TV lost Wi-Fi for a moment.
class _ProfileRefresh {
  const _ProfileRefresh(this.session, {this.invalid = false});

  final AuthSession? session;
  final bool invalid;
}

/// Result of [AuthRepository.pollLogin].
class LoginPollOutcome {
  const LoginPollOutcome(this.status, {this.session, this.reason});

  final LoginPollStatus status;
  final AuthSession? session;

  /// Short diagnostic for a [LoginPollStatus.failed] answer.
  ///
  /// Surfaced in the QR panel: a silent "Sign-in failed" gives no way to tell
  /// a rejected cookie apart from a network hiccup on a TV without a console.
  final String? reason;
}

/// QR-code based account login plus session persistence.
abstract class AuthRepository {
  /// In-memory session, restored from disk at startup.
  AuthSession get session;

  /// Run-only incognito mode. The local profile stays signed in while ordinary
  /// content requests omit the account cookie.
  bool get isAnonymous;

  /// Enables/disables incognito mode without dropping the persisted session.
  void setAnonymous(bool anonymous);

  /// Restores the persisted session into memory and injects its cookies into
  /// the network client, without any network I/O.
  ///
  /// Called once before the first frame so every request — including the
  /// startup feed — carries the signed-in cookie. [restore] can then refresh
  /// the profile in the background without gating app startup on the network.
  Future<AuthSession> restoreLocal();

  /// Refreshes the already-restored profile against the account endpoint.
  ///
  /// Never logs out on a network failure; only an explicit "not logged in"
  /// answer from the endpoint drops the session.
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
  AuthRepositoryImpl(this._api, this._store, this._cookies, this._tickets);

  final PiliApi _api;
  final AuthSessionStore _store;
  final SessionCookies _cookies;
  final LoginTicketResolver _tickets;

  AuthSession _session = AuthSessionX.guest;

  @override
  AuthSession get session => _session;

  @override
  bool get isAnonymous => _cookies.isAnonymous;

  @override
  void setAnonymous(bool anonymous) => _cookies.setAnonymous(anonymous);

  @override
  Future<AuthSession> restoreLocal() async {
    final AuthSession stored = await _store.read();
    if (!stored.isLogin || stored.cookies.isEmpty) {
      _session = AuthSessionX.guest;
      _cookies.clear();
      return _session;
    }
    _session = stored;
    // Inject before any request leaves: the startup feed and nav both read
    // these cookies synchronously, so an un-injected jar means a guest feed.
    _cookies.update(stored.cookieHeader);
    return _session;
  }

  @override
  Future<AuthSession> restore() async {
    // Idempotent: restoreLocal already ran before the first frame. Re-reading
    // keeps a direct restore() call correct on its own, and re-injecting the
    // jar is harmless.
    await restoreLocal();
    if (!_session.isLogin) return _session;
    final _ProfileRefresh refreshed = await _refreshProfile(_session);
    if (refreshed.invalid) {
      // The cookie jar is rejected by the account endpoint: keep the guest
      // state instead of spending every later request on a dead session.
      await _dropSession();
      return _session;
    }
    if (refreshed.session != null) {
      _session = refreshed.session!;
      await _store.write(_session);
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
          // The payload is a `crossDomain?ticket=…` redirect, not a cookie jar:
          // following it is what sets SESSDATA (see [LoginTicketResolver]).
          final Map<String, String> cookies = await _tickets.exchange(data.url);
          if (cookies.isEmpty) {
            return LoginPollOutcome(
              LoginPollStatus.failed,
              reason: '确认成功，但 ticket 未换到 Cookie：${data.url}',
            );
          }
          AuthSession session = AuthSession(
            isLogin: true,
            mid: int.tryParse(cookies['DedeUserID'] ?? '') ?? 0,
            cookies: cookies,
          );
          _cookies.update(session.cookieHeader);
          _ProfileRefresh refreshed = await _refreshProfile(session);
          if (refreshed.invalid) {
            // Right after a confirmed scan the cookie can need one more beat
            // to become valid on the account endpoint; a single retry costs
            // 400ms and removes a whole class of false failures.
            await Future<void>.delayed(const Duration(milliseconds: 400));
            refreshed = await _refreshProfile(session);
          }
          if (refreshed.invalid) {
            await _dropSession();
            return const LoginPollOutcome(
              LoginPollStatus.failed,
              reason: '账号接口拒绝了这个 Cookie（SESSDATA 无效）',
            );
          }
          if (refreshed.session != null) {
            session = refreshed.session!;
          }
          _session = session;
          _cookies.setAnonymous(false);
          await _store.write(session);
          return LoginPollOutcome(LoginPollStatus.success, session: session);
        case 86101:
          return const LoginPollOutcome(LoginPollStatus.waiting);
        case 86090:
          return const LoginPollOutcome(LoginPollStatus.scanned);
        case 86038:
          return const LoginPollOutcome(LoginPollStatus.expired);
        default:
          return LoginPollOutcome(
            LoginPollStatus.failed,
            reason:
                'poll code=${data.code}'
                '${data.message.trim().isEmpty ? '' : ' ${data.message}'}',
          );
      }
    } catch (error) {
      return LoginPollOutcome(
        LoginPollStatus.failed,
        reason: 'poll 请求异常: $error',
      );
    }
  }

  @override
  Future<AuthSession> signOut() async {
    await _dropSession();
    return _session;
  }

  Future<void> _dropSession() async {
    await _store.clear();
    _cookies.clear();
    _session = AuthSessionX.guest;
  }

  /// Reads display fields from `/x/web-interface/nav`.
  Future<_ProfileRefresh> _refreshProfile(AuthSession session) async {
    try {
      final NavResponse response = await _api.nav();
      final NavData? data = response.data;
      if (response.code != 0 || data == null) {
        return const _ProfileRefresh(null);
      }
      if (!data.isLogin) {
        return const _ProfileRefresh(null, invalid: true);
      }
      return _ProfileRefresh(
        session.copyWith(
          isLogin: true,
          mid: data.mid == 0 ? session.mid : data.mid,
          uname: data.uname,
          face: data.face.trim().isEmpty ? session.face : _secureUrl(data.face),
          level: data.level,
          experience: data.experience,
          currentExp: data.currentExp,
          nextExp: data.nextExp,
          isSeniorMember: data.isSeniorMember,
          money: data.money,
          vipStatus: data.vipStatus,
          vipType: data.vipType,
        ),
      );
    } catch (_) {
      return const _ProfileRefresh(null);
    }
  }
}

/// Bilibili avatar hosts still answer over plain HTTP, which Android blocks.
String _secureUrl(String url) =>
    url.startsWith('http://') ? 'https://${url.substring(7)}' : url;
