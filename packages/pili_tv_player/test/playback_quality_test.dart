import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_player/pili_tv_player.dart';

void main() {
  group('playback quality', () {
    test('1080P and the progressive tiers are offered in descending order', () {
      expect(TvPlaybackController.playbackQualities, <int>[80, 64, 32, 16]);
    });

    test('labels map qn tiers to human-readable quality', () {
      expect(formatPlaybackQuality(80), '1080P');
      expect(formatPlaybackQuality(64), '720P');
      expect(formatPlaybackQuality(32), '480P');
      expect(formatPlaybackQuality(16), '360P');
    });

    test('unknown or unresolved tier renders as Auto', () {
      expect(formatPlaybackQuality(0), 'Auto');
      expect(formatPlaybackQuality(120), 'Auto');
    });

    test('stream source carries the actually served quality', () {
      const TvStreamSource source = TvStreamSource(
        url: 'https://cdn.example.com/32.mp4',
        quality: 32,
      );
      expect(source.quality, 32);
      expect(source.isEmpty, isFalse);
      expect(source.isValid, isTrue);
      expect(source.isDash, isFalse);
      expect(TvStreamSource.empty.quality, 0);
    });
  });

  group('DASH stream source', () {
    const TvStreamSource dash = TvStreamSource(
      url: 'https://cdn.example.com/80.m4s',
      mirrors: <String>['https://mirror.example.com/80.m4s'],
      audioUrl: 'https://cdn.example.com/audio.m4s',
      audioMirrors: <String>['https://mirror.example.com/audio.m4s'],
      quality: 80,
      isDash: true,
    );

    test('video and audio candidates both try the primary CDN first', () {
      expect(dash.candidates, <String>[
        'https://cdn.example.com/80.m4s',
        'https://mirror.example.com/80.m4s',
      ]);
      expect(dash.audioCandidates, <String>[
        'https://cdn.example.com/audio.m4s',
        'https://mirror.example.com/audio.m4s',
      ]);
    });

    test('a DASH source without an audio track is invalid', () {
      const TvStreamSource missingAudio = TvStreamSource(
        url: 'https://cdn.example.com/80.m4s',
        isDash: true,
      );
      expect(missingAudio.isEmpty, isFalse);
      expect(missingAudio.isValid, isFalse);
    });
  });
}
