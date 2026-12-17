import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_player/pili_tv_player.dart';

void main() {
  group('playback quality', () {
    test('only progressive tiers the player can deliver are offered', () {
      expect(TvPlaybackController.playbackQualities, <int>[64, 32, 16]);
    });

    test('labels map qn tiers to human-readable quality', () {
      expect(formatPlaybackQuality(64), '720P');
      expect(formatPlaybackQuality(32), '480P');
      expect(formatPlaybackQuality(16), '360P');
    });

    test('unknown or unresolved tier renders as Auto', () {
      expect(formatPlaybackQuality(0), 'Auto');
      expect(formatPlaybackQuality(80), 'Auto');
    });

    test('stream source carries the actually served quality', () {
      const TvStreamSource source = TvStreamSource(
        url: 'https://cdn.example.com/32.mp4',
        quality: 32,
      );
      expect(source.quality, 32);
      expect(source.isEmpty, isFalse);
      expect(TvStreamSource.empty.quality, 0);
    });
  });
}
