import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/src/auth/login_ticket.dart';

void main() {
  test('reduces Set-Cookie headers to the session jar', () {
    // Exactly what crossDomain answers with once the ticket is redeemed.
    final Map<String, String> cookies = cookiesFromSetCookie(<String>[
      'SESSDATA=7f2a9c%2C1770000000%2Cb1c2*11; Path=/; Domain=.bilibili.com; '
          'Expires=Wed, 01 Jan 2027 00:00:00 GMT; HttpOnly; Secure',
      'bili_jct=deadbeefcafe; Path=/; Domain=.bilibili.com',
      'DedeUserID=3456789; Path=/; Domain=.bilibili.com',
      'DedeUserID__ckMd5=a1b2c3d4e5f6a7b8; Path=/',
    ]);
    expect(cookies['SESSDATA'], '7f2a9c%2C1770000000%2Cb1c2*11');
    expect(cookies['bili_jct'], 'deadbeefcafe');
    expect(cookies['DedeUserID'], '3456789');
    expect(cookies['DedeUserID__ckMd5'], 'a1b2c3d4e5f6a7b8');
  });

  test('ignores unrelated and malformed headers', () {
    final Map<String, String> cookies = cookiesFromSetCookie(<String>[
      'buvid3=ABC123infoc; Path=/',
      'Path=/',
      '=novalue',
      'SESSDATA=; Path=/',
      'bili_jct=keep; Path=/',
    ]);
    expect(cookies.keys, <String>['bili_jct']);
    expect(cookiesFromSetCookie(null), isEmpty);
    expect(cookiesFromSetCookie(const <String>[]), isEmpty);
  });
}
