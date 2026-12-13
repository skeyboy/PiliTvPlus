import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_update/pili_tv_update.dart';

Map<String, dynamic> _asset(String name, {int size = 100}) =>
    <String, dynamic>{
      'name': name,
      'size': size,
      'browser_download_url': 'https://example.com/$name',
    };

TvRelease _release(List<Map<String, dynamic>> assets) =>
    TvRelease.fromGitHubJson(<String, dynamic>{
      'tag_name': 'v0.1.2',
      'name': 'PiliTvPlus 0.1.2',
      'body': '### 新增\n- ABI 拆分安装包',
      'html_url': 'https://github.com/skeyboy/PiliTvPlus/releases/tag/v0.1.2',
      'published_at': '2026-12-13T10:00:00Z',
      'assets': <dynamic>[
        ...assets,
        _asset('notes.md', size: 10),
      ],
    });

void main() {
  test('parses split APK assets and picks the matching ABI', () {
    final TvRelease release = _release(<Map<String, dynamic>>[
      _asset('PiliTvPlus-v0.1.2-armeabi-v7a.apk', size: 60),
      _asset('PiliTvPlus-v0.1.2-arm64-v8a.apk', size: 80),
    ]);

    expect(release.version, 'v0.1.2');
    expect(release.hasApk, isTrue);
    expect(release.apkAssets, hasLength(2));
    expect(release.notes, contains('ABI'));
    expect(release.publishedAt, isNotNull);

    expect(
      release.apkForAbi('armeabi-v7a')?.name,
      'PiliTvPlus-v0.1.2-armeabi-v7a.apk',
    );
    expect(
      release.apkForAbi('arm64-v8a')?.name,
      'PiliTvPlus-v0.1.2-arm64-v8a.apk',
    );
    // Two split packages and an unknown ABI: guessing would install the
    // wrong architecture, so no asset is returned.
    expect(release.apkForAbi('x86_64'), isNull);
    expect(release.apkForAbi(null), isNull);
  });

  test('falls back to a universal APK when no exact ABI match exists', () {
    final TvRelease release = _release(<Map<String, dynamic>>[
      _asset('PiliTvPlus-v0.1.2-arm64-v8a.apk'),
      _asset('PiliTvPlus-v0.1.2-universal.apk'),
    ]);

    expect(
      release.apkForAbi('armeabi-v7a')?.name,
      'PiliTvPlus-v0.1.2-universal.apk',
    );
    expect(release.apkForAbi(null)?.isUniversal, isTrue);
  });

  test('legacy single APK is still installable', () {
    final TvRelease release = _release(<Map<String, dynamic>>[
      _asset('PiliTvPlus-v0.1.2.apk'),
    ]);

    expect(release.apkForAbi('arm64-v8a')?.name, 'PiliTvPlus-v0.1.2.apk');
    expect(release.apkForAbi('armeabi-v7a')?.name, 'PiliTvPlus-v0.1.2.apk');
  });

  test('a release without APK is still showable', () {
    final TvRelease release = TvRelease.fromGitHubJson(<String, dynamic>{
      'tag_name': '0.1.2',
      'body': '',
      'html_url': 'https://example.com/release',
      'assets': <dynamic>[],
    });
    expect(release.hasApk, isFalse);
    expect(release.apkForAbi('arm64-v8a'), isNull);
    expect(release.notes, isEmpty);
  });
}
