import 'package:dio/dio.dart';

import 'qr_redirect.dart';

/// Set-Cookie headers of one answer, reduced to the session cookies.
///
/// Each entry looks like
/// `SESSDATA=7f2a%2C1770...%2Cb1c2*11; Path=/; Domain=.bilibili.com; HttpOnly`
/// so only the part before the first `;` is the cookie itself.
Map<String, String> cookiesFromSetCookie(List<String>? headers) {
  if (headers == null || headers.isEmpty) {
    return const <String, String>{};
  }
  final Map<String, String> cookies = <String, String>{};
  for (final String header in headers) {
    final int end = header.indexOf(';');
    final String pair = end < 0 ? header : header.substring(0, end);
    final int separator = pair.indexOf('=');
    if (separator <= 0) continue;
    final String name = pair.substring(0, separator).trim();
    final String value = pair.substring(separator + 1).trim();
    if (!sessionCookieNames.contains(name) || value.isEmpty) continue;
    cookies[name] = value;
  }
  return cookies;
}

/// Turns the QR success redirect into a replayable cookie jar.
///
/// The current payload is
/// `https://passport.biligame.com/x/passport-login/web/crossDomain?ticket=…&gourl=…`
/// — it carries **no** cookies. Following that URL is what mints them: the
/// (302) answer sets `SESSDATA`/`bili_jct`/`DedeUserID` on `.bilibili.com`.
/// Older payloads inline the jar in the query string, so both shapes are read;
/// a `cookie_info.cookies[]` body (the legacy `getLoginInfo` shape) is accepted
/// too.
class LoginTicketResolver {
  LoginTicketResolver(this._dio);

  final Dio _dio;

  /// Bilibili redirects at most twice (crossDomain → www → passport); a cap
  /// keeps a looping Location header from hanging the login panel.
  static const int _maxHops = 4;

  /// Resolves [url] into cookies, or an empty map when the exchange fails.
  Future<Map<String, String>> exchange(String url) async {
    final Map<String, String> inline = parseQrRedirectCookies(url);
    final Map<String, String> jar = <String, String>{...inline};
    if (jar['SESSDATA'] != null) {
      return jar;
    }
    final Uri? parsed = Uri.tryParse(url);
    if (parsed == null || !parsed.hasScheme) {
      return jar;
    }
    Uri current = parsed;
    for (int hop = 0; hop < _maxHops; hop++) {
      final Response<dynamic> response;
      try {
        // Redirects are not followed automatically: the cookies live on the
        // 3xx answer itself and Dio throws those headers away when it follows.
        response = await _dio.getUri<dynamic>(
          current,
          options: Options(
            followRedirects: false,
            validateStatus: (_) => true,
            receiveTimeout: const Duration(seconds: 12),
            sendTimeout: const Duration(seconds: 8),
          ),
        );
      } catch (_) {
        break;
      }
      jar.addAll(cookiesFromSetCookie(response.headers.map['set-cookie']));
      jar.addAll(_cookiesFromBody(response.data));
      if (jar['SESSDATA'] != null) {
        break;
      }
      final String location = response.headers.value('location') ?? '';
      if (location.isEmpty) {
        break;
      }
      current = current.resolve(location);
    }
    return jar;
  }

  /// Legacy variant: the ticket answer is JSON with the jar inside.
  Map<String, String> _cookiesFromBody(Object? body) {
    if (body is! Map) return const <String, String>{};
    final Object? data = body['data'];
    final Object? info = data is Map ? data['cookie_info'] : null;
    final Object? list = info is Map ? info['cookies'] : null;
    if (list is! List) return const <String, String>{};
    final Map<String, String> cookies = <String, String>{};
    for (final Object? entry in list) {
      if (entry is! Map) continue;
      final String name = '${entry['name'] ?? ''}';
      final String value = '${entry['value'] ?? ''}';
      if (!sessionCookieNames.contains(name) || value.isEmpty) continue;
      cookies[name] = value;
    }
    return cookies;
  }
}
