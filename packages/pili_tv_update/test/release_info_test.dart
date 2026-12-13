import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_update/pili_tv_update.dart';

void main() {
  test('parses the newest release and prefers a universal APK', () {
    final TvRelease release = TvRelease.fromGitHubJson(<String, dynamic>{
      'tag_name': 'v0.1.1',
      'name': 'PiliTvPlus 0.1.1',
      'body': '### 新增\n- 版本更新',
      'html_url': 'https://github.com/skeyboy/PiliTvPlus/releases/tag/v0.1.1',
      'published_at': '2026-12-13T10:00:00Z',
      'assets': <dynamic>[
        <String, dynamic>{
          'name': 'pili-tv-arm64-v8a.apk',
          'size': 100,
          'browser_download_url': 'https://example.com/arm64.apk',
        },
        <String, dynamic>{
          'name': 'PiliTvPlus-v0.1.1-universal.apk',
          'size': 200,
          'browser_download_url': 'https://example.com/universal.apk',
        },
        <String, dynamic>{
          'name': 'notes.md',
          'size': 10,
          'browser_download_url': 'https://example.com/notes.md',
        },
      ],
    });

    expect(release.version, 'v0.1.1');
    expect(release.hasApk, isTrue);
    expect(release.apkName, 'PiliTvPlus-v0.1.1-universal.apk');
    expect(release.apkUrl, 'https://example.com/universal.apk');
    expect(release.apkSize, 200);
    expect(release.notes, contains('新增'));
    expect(release.publishedAt, isNotNull);
  });

  test('a release without APK is still showable', () {
    final TvRelease release = TvRelease.fromGitHubJson(<String, dynamic>{
      'tag_name': '0.1.2',
      'body': '',
      'html_url': 'https://example.com/release',
      'assets': <dynamic>[],
    });
    expect(release.hasApk, isFalse);
    expect(release.notes, isEmpty);
  });
}
