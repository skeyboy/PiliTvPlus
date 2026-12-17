import 'package:injectable/injectable.dart';

/// Mutable holder for the cookie header of the signed-in account.
///
/// The Dio interceptor and every repository read this synchronously, so a
/// successful login applies to the next request without rebuilding the client.
@lazySingleton
class SessionCookies {
  String _header = '';
  bool _anonymous = false;

  /// Cookie header for ordinary content requests.
  ///
  /// PiliPlus' incognito mode keeps the signed-in profile on screen while
  /// sending content requests as a guest. The account cookie remains available
  /// through [accountHeader] for endpoints that must keep working (nav/profile,
  /// login polling), so toggling incognito never logs the user out.
  String get header => _anonymous ? '' : _header;

  /// Cookie header reserved for account/login endpoints.
  String get accountHeader => _header;

  bool get isAnonymous => _anonymous;

  bool get hasSession => header.isNotEmpty;

  void update(String header) {
    _header = header;
  }

  void setAnonymous(bool anonymous) {
    _anonymous = anonymous;
  }

  void clear() {
    _header = '';
    _anonymous = false;
  }
}
