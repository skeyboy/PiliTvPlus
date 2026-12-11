/// Web-endpoint constants mirrored from the reference PiliPlus project.
///
/// Kept inside the data package so the network layer does not require any
/// additional cross-package dependencies.
abstract final class PiliApiConstants {
  static const String baseUrl = 'https://api.bilibili.com';
  static const String popularPath = '/x/web-interface/popular';
  static const String recommendPath =
      '/x/web-interface/wbi/index/top/feed/rcmd';
  static const String rankingPath = '/x/web-interface/ranking/v2';

  static const String webUserAgent =
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36';
  static const String referer = 'https://www.bilibili.com/';

  static const Map<String, dynamic> webHeaders = <String, dynamic>{
    'User-Agent': webUserAgent,
    'Referer': referer,
  };
}
