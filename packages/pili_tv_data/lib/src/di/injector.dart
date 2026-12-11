import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pili_tv_core/pili_tv_core.dart' show getIt;

import '../api/pili_api.dart';
import '../api/pili_constants.dart';
import '../auth/session_cookies.dart';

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
  Dio dio(SessionCookies cookies) => Dio(
    BaseOptions(
      baseUrl: PiliApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      headers: PiliApiConstants.webHeaders,
    ),
  )..interceptors.add(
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

  @lazySingleton
  PiliApi piliApi(Dio dio) => PiliApi(dio);
}
