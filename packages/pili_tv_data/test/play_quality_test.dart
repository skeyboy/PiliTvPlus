import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_data/src/api/pili_api.dart';
import 'package:pili_tv_data/src/models/play_url_data.dart';
import 'package:pili_tv_data/src/models/play_url_response.dart';

/// Records every requested `qn` and mirrors Bili's two response shapes:
/// progressive MP4 (`fnval=0`) and separate DASH streams (`fnval=16`).
class _QualityApi implements PiliApi {
  _QualityApi(this.available, {this.dashVideoId});

  /// Progressive tiers the fake account may watch.
  final Set<int> available;

  /// When set, the DASH response serves this video `id` (null = refused).
  final int? dashVideoId;
  final List<int> requested = <int>[];
  final List<int> dashRequested = <int>[];

  @override
  Future<PlayUrlResponse> playUrl({
    required String bvid,
    required int cid,
    int quality = 64,
    int fnval = 0,
    int fnver = 0,
    int fourk = 1,
  }) async {
    requested.add(quality);
    if (fnval & 16 != 0) {
      dashRequested.add(quality);
      final int? id = dashVideoId;
      if (id == null) {
        return const PlayUrlResponse(code: -404, message: 'DASH refused');
      }
      return PlayUrlResponse(
        code: 0,
        data: PlayUrlData(
          quality: quality,
          timelength: 1000,
          dash: PlayUrlDash(
            video: <PlayUrlDashStream>[
              PlayUrlDashStream(
                id: id,
                baseUrl: 'https://cdn.example.com/$id.mp4',
                backupUrl: <String>['https://mirror.example.com/$id.mp4'],
                codecs: 'avc1.640032',
                mimeType: 'video/mp4',
              ),
            ],
            audio: <PlayUrlDashStream>[
              // Higher-bandwidth FLAC is deliberately listed first: the
              // repository must pick the playable AAC track instead.
              PlayUrlDashStream(
                id: 30280,
                baseUrl: 'https://cdn.example.com/lossless.flac',
                codecs: 'fLaC',
                mimeType: 'audio/flac',
                bandwidth: 999999,
              ),
              PlayUrlDashStream(
                id: 30216,
                baseUrl: 'https://cdn.example.com/aac.m4s',
                backupUrl: <String>['https://mirror.example.com/aac.m4s'],
                codecs: 'mp4a.40.2',
                mimeType: 'audio/mp4',
                bandwidth: 64000,
              ),
            ],
          ),
        ),
      );
    }
    if (!available.contains(quality)) {
      return const PlayUrlResponse(code: -404, message: 'tier refused');
    }
    return PlayUrlResponse(
      code: 0,
      data: PlayUrlData(
        quality: quality,
        timelength: 1000,
        durl: <PlayUrlSegment>[
          PlayUrlSegment(url: 'https://cdn.example.com/$quality.mp4'),
        ],
      ),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test(
    'DASH 1080P with its audio track wins when nothing is requested',
    () async {
      final api = _QualityApi(<int>{64, 32, 16}, dashVideoId: 80);
      final PiliRepository repo = PiliRepositoryImpl(api);

      final VideoPlayInfo info = await repo.loadPlayInfo(bvid: 'BV1', cid: 1);

      expect(api.dashRequested, <int>[80]);
      expect(api.requested, <int>[80]);
      expect(info.isDash, isTrue);
      expect(info.quality, 80);
      expect(info.url, 'https://cdn.example.com/80.mp4');
      expect(info.backupUrls, <String>['https://mirror.example.com/80.mp4']);
      expect(info.audioUrl, 'https://cdn.example.com/aac.m4s');
      expect(info.audioBackupUrls, <String>[
        'https://mirror.example.com/aac.m4s',
      ]);
    },
  );

  test(
    'a DASH tier capped by the account reports the tier actually served',
    () async {
      final api = _QualityApi(<int>{64}, dashVideoId: 64);
      final PiliRepository repo = PiliRepositoryImpl(api);

      final VideoPlayInfo info = await repo.loadPlayInfo(
        bvid: 'BV1',
        cid: 1,
        quality: 80,
      );

      expect(info.isDash, isTrue);
      expect(info.quality, 64);
      expect(info.url, 'https://cdn.example.com/64.mp4');
    },
  );

  test('a refused DASH request steps down to progressive MP4', () async {
    final api = _QualityApi(<int>{64, 32, 16});
    final PiliRepository repo = PiliRepositoryImpl(api);

    final VideoPlayInfo info = await repo.loadPlayInfo(
      bvid: 'BV1',
      cid: 1,
      quality: 80,
    );

    expect(api.dashRequested, <int>[80]);
    expect(info.isDash, isFalse);
    expect(info.audioUrl, isEmpty);
    expect(info.quality, 64);
    expect(info.url, 'https://cdn.example.com/64.mp4');
  });

  test('no quality requested steps down from the best tier', () async {
    final api = _QualityApi(<int>{32, 16});
    final PiliRepository repo = PiliRepositoryImpl(api);

    final VideoPlayInfo info = await repo.loadPlayInfo(bvid: 'BV1', cid: 1);

    expect(api.requested, <int>[80, 80, 64, 32]);
    expect(info.quality, 32);
    expect(info.url, 'https://cdn.example.com/32.mp4');
  });

  test('a low tier skips DASH entirely and is tried first', () async {
    final api = _QualityApi(<int>{16, 32, 64}, dashVideoId: 80);
    final PiliRepository repo = PiliRepositoryImpl(api);

    final VideoPlayInfo info = await repo.loadPlayInfo(
      bvid: 'BV1',
      cid: 1,
      quality: 16,
    );

    expect(api.dashRequested, isEmpty);
    expect(api.requested.first, 16);
    expect(info.quality, 16);
    expect(info.url, 'https://cdn.example.com/16.mp4');
  });

  test(
    'a refused progressive tier steps down instead of black-screening',
    () async {
      // Simulates an expired VIP: 64 is refused even though it was requested.
      final api = _QualityApi(<int>{32, 16});
      final PiliRepository repo = PiliRepositoryImpl(api);

      final VideoPlayInfo info = await repo.loadPlayInfo(
        bvid: 'BV1',
        cid: 1,
        quality: 64,
      );

      expect(api.requested.first, 64);
      expect(info.quality, 32);
      expect(info.url, isNotEmpty);
    },
  );

  test('all tiers refused yields an empty url', () async {
    final api = _QualityApi(<int>{});
    final PiliRepository repo = PiliRepositoryImpl(api);

    final VideoPlayInfo info = await repo.loadPlayInfo(
      bvid: 'BV1',
      cid: 1,
      quality: 32,
    );

    expect(info.url, isEmpty);
  });

  test('DASH payloads parse from camelCase keys as well', () {
    final PlayUrlData data = PlayUrlData.fromJson(<String, Object?>{
      'quality': 80,
      'dash': <String, Object?>{
        'video': <Object?>[
          <String, Object?>{
            'id': 80,
            'baseUrl': 'https://cdn.example.com/80.mp4',
            'backupUrl': <String>['https://mirror.example.com/80.mp4'],
            'mimeType': 'video/mp4',
            'frameRate': '60',
          },
        ],
        'audio': <Object?>[
          <String, Object?>{
            'id': 30216,
            'baseUrl': 'https://cdn.example.com/aac.m4s',
            'mimeType': 'audio/mp4',
          },
        ],
      },
    });

    expect(data.dash?.video.single.baseUrl, 'https://cdn.example.com/80.mp4');
    expect(data.dash?.video.single.frameRate, '60');
    expect(data.dash?.video.single.backupUrl, <String>[
      'https://mirror.example.com/80.mp4',
    ]);
    expect(data.dash?.audio.single.mimeType, 'audio/mp4');
  });
}
