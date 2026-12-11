import 'package:injectable/injectable.dart';

/// Mutable holder for the cookie header of the signed-in account.
///
/// The Dio interceptor and every repository read this synchronously, so a
/// successful login applies to the next request without rebuilding the client.
@lazySingleton
class SessionCookies {
  String _header = '';

  String get header => _header;

  bool get hasSession => _header.isNotEmpty;

  void update(String header) {
    _header = header;
  }

  void clear() {
    _header = '';
  }
}
