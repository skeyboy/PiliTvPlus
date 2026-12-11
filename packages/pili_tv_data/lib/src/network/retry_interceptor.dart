import 'package:dio/dio.dart';

/// Retries an idempotent request once when no response ever arrived.
///
/// A TV is usually on Wi-Fi, and a box that just woke up often loses its first
/// route for a few hundred milliseconds: the request dies with a connection
/// error, the repository falls back to offline samples, and the user sees mock
/// content until the next manual refresh. One delayed retry absorbs that
/// class of failure without adding load — it never fires for an HTTP status,
/// only for a transport that produced nothing.
class RetryOnConnectionFailureInterceptor extends Interceptor {
  RetryOnConnectionFailureInterceptor(
    this._dio, {
    this.retries = 1,
    this.delay = const Duration(milliseconds: 250),
  });

  static const String _attemptKey = 'pili_tv.retry_attempt';

  final Dio _dio;

  /// Additional attempts after the first failure.
  final int retries;

  final Duration delay;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (!_shouldRetry(err)) {
      handler.next(err);
      return;
    }
    final int attempt = (err.requestOptions.extra[_attemptKey] as int?) ?? 0;
    await Future<void>.delayed(delay);
    try {
      final Response<dynamic> response = await _dio.fetch<dynamic>(
        err.requestOptions.copyWith(
          extra: <String, dynamic>{
            ...err.requestOptions.extra,
            _attemptKey: attempt + 1,
          },
        ),
      );
      handler.resolve(response);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  bool _shouldRetry(DioException err) {
    if (err.requestOptions.method.toUpperCase() != 'GET') return false;
    if (err.requestOptions.cancelToken?.isCancelled ?? false) return false;
    final int attempt = (err.requestOptions.extra[_attemptKey] as int?) ?? 0;
    if (attempt >= retries) return false;
    return switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError => true,
      _ => false,
    };
  }
}
