import 'package:dio/dio.dart' show Dio;
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_data/src/api/pili_api.dart';
import 'package:pili_tv_data/src/auth/login_ticket.dart';

class _MemorySessionStore implements AuthSessionStore {
  _MemorySessionStore(this.session);

  AuthSession session;
  int writes = 0;
  int clears = 0;

  @override
  Future<AuthSession> read() async => session;

  @override
  Future<void> write(AuthSession session) async {
    writes++;
    this.session = session;
  }

  @override
  Future<void> clear() async {
    clears++;
    session = AuthSessionX.guest;
  }
}

AuthSession _signedIn() => AuthSession(
  isLogin: true,
  mid: 42,
  uname: 'tester',
  cookies: const <String, String>{
    'SESSDATA': 'abc',
    'bili_jct': 'csrf',
    'DedeUserID': '42',
  },
);

/// restoreLocal is local-only: the API must never be touched. A real Dio
/// client with no adapter is fine here — restoreLocal makes no request.
AuthRepositoryImpl _repository(_MemorySessionStore store, SessionCookies jar) =>
    AuthRepositoryImpl(
      PiliApi(Dio()),
      store,
      jar,
      LoginTicketResolver(Dio()),
    );

void main() {
  test('restoreLocal adopts persisted session and injects cookies', () async {
    final store = _MemorySessionStore(_signedIn());
    final cookies = SessionCookies();
    final repository = _repository(store, cookies);

    final AuthSession restored = await repository.restoreLocal();

    expect(restored.isLogin, isTrue);
    expect(repository.session.mid, 42);
    expect(cookies.hasSession, isTrue);
    expect(cookies.header, contains('SESSDATA=abc'));
    expect(cookies.header, contains('bili_jct=csrf'));
    expect(store.writes, 0);
    expect(store.clears, 0);
  });

  test('restoreLocal falls back to guest and clears a stale jar', () async {
    final store = _MemorySessionStore(AuthSessionX.guest);
    final cookies = SessionCookies()
      ..update('SESSDATA=stale');
    final repository = _repository(store, cookies);

    final AuthSession restored = await repository.restoreLocal();

    expect(restored.isLogin, isFalse);
    expect(cookies.hasSession, isFalse);
  });
}
