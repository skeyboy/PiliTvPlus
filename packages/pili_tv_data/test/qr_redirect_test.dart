import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/src/auth/qr_redirect.dart';

/// The shape bilibili actually answers with once the phone confirms a scan.
const String _redirect =
    'https://passport.biligame.com/crossDomain'
    '?DedeUserID=3456789'
    '&DedeUserID__ckMd5=a1b2c3d4e5f6a7b8'
    '&Expires=1770000000'
    '&SESSDATA=7f2a9c%2C1770000000%2Cb1c2*11'
    '&bili_jct=deadbeefcafe'
    '&gourl=https%3A%2F%2Fwww.bilibili.com';

void main() {
  test('keeps SESSDATA percent-encoded', () {
    final Map<String, String> cookies = parseQrRedirectCookies(_redirect);
    // Decoding this to "7f2a9c,177...*11" makes /nav answer "not logged in".
    expect(cookies['SESSDATA'], '7f2a9c%2C1770000000%2Cb1c2*11');
    expect(cookies['SESSDATA'], isNot(contains(',')));
  });

  test('keeps the whole session jar and drops non-cookie params', () {
    final Map<String, String> cookies = parseQrRedirectCookies(_redirect);
    expect(cookies.keys, containsAll(<String>[
      'SESSDATA',
      'bili_jct',
      'DedeUserID',
      'DedeUserID__ckMd5',
    ]));
    // Both are query parameters of the redirect, not cookies.
    expect(cookies.containsKey('Expires'), isFalse);
    expect(cookies.containsKey('gourl'), isFalse);
  });

  test('replays as a single valid Cookie header', () {
    final String header = parseQrRedirectCookies(_redirect).entries
        .map((MapEntry<String, String> e) => '${e.key}=${e.value}')
        .join('; ');
    expect(header, contains('SESSDATA=7f2a9c%2C1770000000%2Cb1c2*11'));
    expect(header, isNot(contains(',1770000000,')));
  });

  test('malformed input degrades to an empty jar', () {
    expect(parseQrRedirectCookies(''), isEmpty);
    expect(parseQrRedirectCookies('https://x.com/'), isEmpty);
    expect(parseQrRedirectCookies('https://x.com/?'), isEmpty);
    expect(parseQrRedirectCookies('https://x.com/?SESSDATA='), isEmpty);
    expect(parseQrRedirectCookies('https://x.com/?=value'), isEmpty);
  });
}
