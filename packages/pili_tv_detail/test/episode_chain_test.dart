import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_detail/pili_tv_detail.dart';

VideoSeasonEpisode _episode(String bvid, int index) => VideoSeasonEpisode(
  bvid: bvid,
  title: 'Episode $index',
  index: index,
);

void main() {
  group('initialDetailTabIndex (right-pane entry tab)', () {
    test('opens on 剧集 when the video has a season', () {
      expect(initialDetailTabIndex(hasSeason: true), 0);
    });

    test('opens on 相关推荐 when there is no season to show', () {
      expect(initialDetailTabIndex(hasSeason: false), 1);
    });
  });

  group('nextEpisodeBvid (season auto-play ordering)', () {
    final List<VideoSeasonEpisode> season = <VideoSeasonEpisode>[
      _episode('BV1', 1),
      _episode('BV2', 2),
      _episode('BV3', 3),
    ];

    test('advances to the following episode', () {
      expect(nextEpisodeBvid(season, 'BV1'), 'BV2');
      expect(nextEpisodeBvid(season, 'BV2'), 'BV3');
    });

    test('stops at the last episode', () {
      expect(nextEpisodeBvid(season, 'BV3'), isNull);
    });

    test('does nothing outside a season or with one episode', () {
      expect(nextEpisodeBvid(const <VideoSeasonEpisode>[], 'BV1'), isNull);
      expect(nextEpisodeBvid(<VideoSeasonEpisode>[_episode('BV1', 1)], 'BV1'), isNull);
    });

    test('ignores an unknown current episode', () {
      expect(nextEpisodeBvid(season, 'BVX'), isNull);
    });

    test('skips a blank next bvid rather than switching to nothing', () {
      final List<VideoSeasonEpisode> withBlank = <VideoSeasonEpisode>[
        _episode('BV1', 1),
        VideoSeasonEpisode(title: 'blank', index: 2),
      ];
      expect(nextEpisodeBvid(withBlank, 'BV1'), isNull);
    });
  });
}
