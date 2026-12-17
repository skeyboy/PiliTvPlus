import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/pili_tv_data.dart';

void main() {
  test('incognito hides the account cookie from content requests only', () {
    final cookies = SessionCookies();
    cookies.update('SESSDATA=abc');

    expect(cookies.header, 'SESSDATA=abc');
    expect(cookies.accountHeader, 'SESSDATA=abc');
    expect(cookies.hasSession, isTrue);

    cookies.setAnonymous(true);
    expect(cookies.header, isEmpty);
    expect(cookies.accountHeader, 'SESSDATA=abc');
    expect(cookies.hasSession, isFalse);
    expect(cookies.isAnonymous, isTrue);

    // Account endpoints must keep working while content is anonymous.
    expect(requestUsesAccountCookies('/x/web-interface/nav'), isTrue);
    expect(
      requestUsesAccountCookies('/passport-login/web/qrcode/poll'),
      isTrue,
    );
    // History/favourites/watch-later are content and must become guest calls.
    expect(
      requestUsesAccountCookies('/x/web-interface/history/cursor'),
      isFalse,
    );
    expect(requestUsesAccountCookies('/x/v2/fav/folder'), isFalse);

    cookies.clear();
    expect(cookies.header, isEmpty);
    expect(cookies.accountHeader, isEmpty);
    expect(cookies.isAnonymous, isFalse);
  });
}
