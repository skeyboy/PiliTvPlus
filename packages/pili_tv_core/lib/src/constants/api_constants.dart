/// API constants mirrored from the reference PiliPlus project.
abstract final class ApiConstants {
  static const String apiBaseUrl = 'https://api.bilibili.com';
  static const String appBaseUrl = 'https://app.bilibili.com';

  static const String popular = '/x/web-interface/popular';
  static const String recommend = '/x/web-interface/wbi/index/top/feed/rcmd';
  static const String ranking = '/x/web-interface/ranking/v2';
  static const String videoDetail = '/x/web-interface/view';

  static const String webUserAgent =
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36';
}
