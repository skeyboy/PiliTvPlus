import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_data/src/models/video_detail_data.dart';

void main() {
  group('ugc_season parsing', () {
    test('nested sections and episodes decode into flat-capable episodes', () {
      final VideoDetailData data = VideoDetailData.fromJson(<String, Object?>{
        'aid': 1,
        'bvid': 'BV1',
        'ugc_season': <String, Object?>{
          'id': 99,
          'title': 'Test season',
          'cover': 'http://example.com/season.jpg',
          'sections': <Object?>[
            <String, Object?>{
              'episodes': <Object?>[
                <String, Object?>{
                  'bvid': 'BV1',
                  'cid': 10,
                  'title': 'Part 1',
                  'cover': 'http://example.com/1.jpg',
                  'duration': 600,
                  'index': 1,
                },
                <String, Object?>{
                  'bvid': 'BV2',
                  'cid': 20,
                  'title': 'Part 2',
                  'cover': 'https://example.com/2.jpg',
                  'duration': 720,
                  'index': 2,
                },
              ],
            },
          ],
        },
      });

      expect(data.season.title, 'Test season');
      expect(data.season.sections, hasLength(1));
      final List<VideoSeasonEpisode> episodes =
          data.season.sections.first.episodes;
      expect(episodes, hasLength(2));
      expect(episodes.first.bvid, 'BV1');
      expect(episodes.first.coverUrl, 'http://example.com/1.jpg');
      expect(episodes.first.durationSeconds, 600);
      expect(episodes.first.index, 1);
      expect(episodes.last.index, 2);
    });

    test('missing ugc_season yields an empty season', () {
      final VideoDetailData data = VideoDetailData.fromJson(<String, Object?>{
        'bvid': 'BV1',
      });
      expect(data.season.sections, isEmpty);
      expect(data.season.title, '');
    });

    test('VideoDetailModel carries episodes through fromJson', () {
      final VideoDetailModel model = VideoDetailModel.fromJson(
        <String, Object?>{
          'bvid': 'BV1',
          'title': 't',
          'coverUrl': '',
          'author': 'a',
          'seasonTitle': 'S',
          'episodes': <Object?>[
            <String, Object?>{'bvid': 'BV1', 'title': 'E1', 'index': 1},
            <String, Object?>{'bvid': 'BV2', 'title': 'E2', 'index': 2},
          ],
        },
      );
      expect(model.seasonTitle, 'S');
      expect(model.episodes.map((e) => e.bvid).toList(), <String>['BV1', 'BV2']);
    });
  });
}
