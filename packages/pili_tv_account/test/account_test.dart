import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_account/src/auth/auth_labels.dart';
import 'package:pili_tv_account/src/providers/auth_providers.dart';
import 'package:pili_tv_account/src/providers/privacy_provider.dart';

class FakeAuthRepository implements AuthRepository {
  final requests = <Completer<LoginQrData?>>[];
  int polls = 0;
  bool anonymous = false;
  @override
  AuthSession get session => const AuthSession();
  @override
  bool get isAnonymous => anonymous;
  @override
  void setAnonymous(bool value) => anonymous = value;
  @override
  Future<AuthSession> restoreLocal() async => session;
  @override
  Future<AuthSession> restore() async => session;
  @override
  Future<AuthSession> signOut() async => session;
  @override
  Future<NavStat?> loadStat() async => null;
  @override
  Future<LoginQrData?> createLoginQr() {
    final request = Completer<LoginQrData?>();
    requests.add(request);
    return request.future;
  }

  @override
  Future<LoginPollOutcome> pollLogin(String key) async {
    polls++;
    return const LoginPollOutcome(LoginPollStatus.waiting);
  }
}

void main() {
  test('mine destinations align with PiliPlus MineTabType labels', () {
    const zh = AuthLabels(zh: true);
    // PiliPlus: favorite 我的收藏 / history 观看记录 / later 稍后再看 /
    // sub 我的订阅. Favourite is the default (first) destination.
    expect(zh.favorites, '我的收藏');
    expect(zh.history, '观看记录');
    expect(zh.watchLater, '稍后再看');
    expect(zh.subscriptions, '我的订阅');
    // No fake subscription data is promised on TV.
    expect(zh.subscriptionUnavailable, contains('暂未接入'));
  });

  test(
    'nav decodes nested profile and keeps persisted sessions compatible',
    () {
      final profile = NavData.fromJson({
        'isLogin': true,
        'money': 12.5,
        'level_info': {'current_level': 6, 'current_exp': 30000},
        'vip': {'status': 1, 'vipType': 2},
        'is_senior_member': 1,
      });
      expect(profile.level, 6);
      expect(profile.experience, 30000);
      expect(profile.vipStatus, 1);
      expect(profile.vipType, 2);
      expect(profile.isSeniorMember, 1);
      expect(profile.currentExp, 30000);
      expect(profile.nextExp, 0);
      expect(profile.money, 12.5);
      expect(NavData.fromJson(profile.toJson()), profile);
      expect(
        NavData.fromJson({
          'level_info': {'current_exp': 100, 'next_exp': 900},
        }).nextExp,
        900,
      );
      expect(AuthSession.fromJson({'isLogin': true, 'level': 5}).experience, 0);
      expect(NavStat.fromJson({'dynamic_count': 7}).dynamicCount, 7);
    },
  );

  late FakeAuthRepository repository;
  setUp(() {
    repository = FakeAuthRepository();
    getIt.registerSingleton<AuthRepository>(repository);
  });
  tearDown(() async => getIt.reset());

  test(
    'incognito provider toggles repository without dropping the session',
    () {
      final container = ProviderContainer();
      expect(container.read(authPrivacyProvider), isFalse);
      expect(repository.session.isLogin, isFalse);

      container.read(authPrivacyProvider.notifier).set(true);
      expect(repository.anonymous, isTrue);
      expect(container.read(authPrivacyProvider), isTrue);
      expect(repository.session.isLogin, isFalse);

      container.read(authPrivacyProvider.notifier).set(true);
      expect(repository.anonymous, isTrue);

      container.read(authPrivacyProvider.notifier).set(false);
      expect(repository.anonymous, isFalse);
      expect(container.read(authPrivacyProvider), isFalse);
      container.dispose();
    },
  );

  testWidgets('closing during QR creation never restarts polling', (
    tester,
  ) async {
    final container = ProviderContainer();
    final sub = container.listen(loginQrProvider, (_, _) {});
    final notifier = container.read(loginQrProvider.notifier);
    final pending = notifier.start();
    notifier.cancel();
    repository.requests.single.complete(
      const LoginQrData(url: 'https://example.com', qrcodeKey: 'old'),
    );
    await pending;
    await tester.pump(const Duration(seconds: 3));
    expect(container.read(loginQrProvider).status, LoginQrStatus.idle);
    expect(repository.polls, 0);
    sub.close();
    container.dispose();
  });

  testWidgets('refresh ignores older QR response and disposal stops polling', (
    tester,
  ) async {
    final container = ProviderContainer();
    final sub = container.listen(loginQrProvider, (_, _) {});
    final notifier = container.read(loginQrProvider.notifier);
    final first = notifier.start();
    final second = notifier.refresh();
    repository.requests[1].complete(
      const LoginQrData(url: 'https://example.com/new', qrcodeKey: 'new'),
    );
    await second;
    repository.requests[0].complete(
      const LoginQrData(url: 'https://example.com/old', qrcodeKey: 'old'),
    );
    await first;
    expect(container.read(loginQrProvider).qr!.qrcodeKey, 'new');
    sub.close();
    await tester.pump();
    container.dispose();
    await tester.pump(const Duration(seconds: 3));
    expect(repository.polls, 0);
  });
}
