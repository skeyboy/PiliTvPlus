/// Cookie parsing for the QR-login success redirect.
///
/// `POST`-free by design: the handshake answers once with a redirect URL whose
/// query string *is* the cookie jar, so the only job here is to split it
/// without touching the values.
library;

/// Cookie names the QR success redirect hands out.
///
/// `Expires` and `gourl` are part of the same query string but are not
/// cookies, so a whitelist keeps the replayed `Cookie` header clean.
const Set<String> sessionCookieNames = <String>{
  'SESSDATA',
  'bili_jct',
  'DedeUserID',
  'DedeUserID__ckMd5',
  'sid',
};

/// Splits the cookies out of [url], keeping every value **percent-encoded**.
///
/// `SESSDATA` is `...%2C1770...%2Cabc*11` and `%2C` is part of the value a
/// browser replays. Decoding it — what `Uri.queryParameters` does — turns the
/// commas into raw `,` and the account endpoint then answers "not logged in",
/// which is how a confirmed QR scan used to end in "Sign-in failed".
Map<String, String> parseQrRedirectCookies(String url) {
  final int start = url.indexOf('?');
  if (start < 0 || start + 1 >= url.length) {
    return const <String, String>{};
  }
  final Map<String, String> cookies = <String, String>{};
  for (final String pair in url.substring(start + 1).split('&')) {
    final int separator = pair.indexOf('=');
    if (separator <= 0) continue;
    final String name = pair.substring(0, separator);
    final String value = pair.substring(separator + 1);
    if (!sessionCookieNames.contains(name) || value.isEmpty) continue;
    cookies[name] = value;
  }
  return cookies;
}
