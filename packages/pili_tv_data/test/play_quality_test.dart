import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_data/src/api/pili_api.dart';
import 'package:pili_tv_data/src/models/play_url_data.dart';
import 'package:pili_tv_data/src/models/play_url_response.dart';

/// Records every requested `qn` and only serves the tiers marked available,
/// mirroring Bili's "refused tier returns code != 0" behaviour.
class _QualityApi implements PiliApi {
  final Set<int> available;
  final List<int> requested = <int>[];

  _QualityApi(this.available);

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
  test('no quality requested steps down from the best tier', () async {
    final api = _QualityApi(<int>{32, 16});
    final PiliRepository repo = PiliRepositoryImpl(api);

    final VideoPlayInfo info = await repo.loadPlayInfo(bvid: 'BV1', cid: 1);

    expect(api.requested, <int>[64, 32]);
    expect(info.quality, 32);
    expect(info.url, 'https://cdn.example.com/32.mp4');
  });

  test(
    'requested tier is tried first and its real quality is reported',
    () async {
      final api = _QualityApi(<int>{16, 32, 64});
      final PiliRepository repo = PiliRepositoryImpl(api);

      final VideoPlayInfo info = await repo.loadPlayInfo(
        bvid: 'BV1',
        cid: 1,
        quality: 16,
      );

      expect(api.requested.first, 16);
      expect(info.quality, 16);
      expect(info.url, 'https://cdn.example.com/16.mp4');
    },
  );

  test(
    'a refused requested tier steps down instead of black-screening',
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
}
