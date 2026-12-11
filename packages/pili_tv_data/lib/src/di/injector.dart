import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pili_tv_core/pili_tv_core.dart' show getIt;

import '../api/pili_api.dart';
import '../api/pili_constants.dart';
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
          // Authenticated endpoints (nav, playurl, ...) all read the live jar.
          if (cookies.hasSession) {
            options.headers['Cookie'] = cookies.header;
          }
          handler.next(options);
        },
      ),
    );
    return dio;
  }

  @lazySingleton
  PiliApi piliApi(Dio dio) => PiliApi(dio);
}
