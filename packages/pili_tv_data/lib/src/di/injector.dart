import 'dart:math';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pili_tv_cache/pili_tv_cache.dart' show AppDatabase, CacheStore;
import 'package:pili_tv_core/pili_tv_core.dart' show getIt;

import '../api/pili_api.dart';
import '../api/pili_constants.dart';
import '../auth/login_ticket.dart';
import '../auth/session_cookies.dart';
import '../network/retry_interceptor.dart';

import 'injector.config.dart';

/// Registers all data-layer dependencies into the shared [getIt] instance.
@InjectableInit()
Future<void> configureDataDependencies({
  String environment = Environment.prod,
}) async {
  getIt.init(environment: environment);
}

/// Anonymous device identity sent on every request.
///
/// `/x/web-interface/view` answers **412** (intercepted) to a client that has
/// never identified itself, which is why the detail page used to fall back to
/// its offline sample and the player reported "cannot be played" — the fallback
/// model has no `cid`. Any well-formed `buvid3` clears it; keeping one stable
/// value per process also stops the server from treating every request as a
/// brand-new client.
final String _buvid3 = () {
  final Random random = Random.secure();
  String hex(int digits) => List<String>.generate(
    digits,
    (_) => random.nextInt(16).toRadixString(16),
  ).join().toUpperCase();
  return '${hex(8)}-${hex(4)}-${hex(4)}-${hex(4)}-${hex(12)}infoc';
}();

/// Whether a request must keep the real account cookie while incognito mode is
/// active. Content endpoints deliberately do not match: history, favourites and
/// watch-later are account data and must become guest requests in that mode.
bool requestUsesAccountCookies(String path) =>
    path.contains('/x/web-interface/nav') || path.contains('/passport-login/');

/// Provides the configured HTTP client for Retrofit repositories.
@module
abstract class PiliDataModule {
  @lazySingleton
  Dio dio(SessionCookies cookies) {
    final dio = Dio(
      BaseOptions(
        baseUrl: PiliApiConstants.baseUrl,
        // Shorter than the phone defaults on purpose: a TV that lost its
        // Wi-Fi route fails fast and retries (see below) instead of pinning
        // the UI on a spinner for ten seconds.
        connectTimeout: const Duration(seconds: 8),
        receiveTimeout: const Duration(seconds: 12),
        sendTimeout: const Duration(seconds: 8),
        headers: PiliApiConstants.webHeaders,
      ),
    );
    // Registered first so it wraps every other interceptor's failure.
    dio.interceptors.add(RetryOnConnectionFailureInterceptor(dio));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          // The device cookie goes out on every request; the account cookie,
          // when there is one, is appended after it (see [_buvid3]). Nav and
          // passport endpoints keep the real account even in incognito mode;
          // every content request uses the privacy-aware header instead.
          final String device = 'buvid3=$_buvid3';
          final String account = requestUsesAccountCookies(options.path)
              ? cookies.accountHeader
              : cookies.header;
          options.headers['Cookie'] = account.isEmpty
              ? device
              : '$device; $account';
          handler.next(options);
        },
      ),
    );
    return dio;
  }

  @lazySingleton
  PiliApi piliApi(Dio dio) => PiliApi(dio);

  /// Exchanges the QR `crossDomain?ticket=…` redirect for session cookies.
  @lazySingleton
  LoginTicketResolver loginTicketResolver(Dio dio) => LoginTicketResolver(dio);

  /// SQLite cache database — a single lazy singleton shared by the store.
  @lazySingleton
  AppDatabase appDatabase() => AppDatabase();

  @lazySingleton
  CacheStore cacheStore(AppDatabase db) => CacheStore(db);
}
