import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_player/pili_tv_player.dart';

void main() {
  group('playback speed cycle', () {
    test('cycles through the offered rates and wraps to 1.0', () {
      expect(nextPlaybackSpeed(1.0), 1.25);
      expect(nextPlaybackSpeed(1.25), 1.5);
      expect(nextPlaybackSpeed(1.5), 2.0);
      expect(nextPlaybackSpeed(2.0), 0.75);
      expect(nextPlaybackSpeed(0.75), 1.0);
    });

    test('an unknown rate falls back to normal speed', () {
      // indexOf returns -1, so the next index wraps to 0 (1.0).
      expect(playbackSpeedIndex(9.0), -1);
      expect(nextPlaybackSpeed(9.0), 1.0);
    });

    test('label drops trailing zeros but keeps fractional rates', () {
      expect(formatPlaybackSpeed(1.0), '1x');
      expect(formatPlaybackSpeed(2.0), '2x');
      expect(formatPlaybackSpeed(1.25), '1.25x');
      expect(formatPlaybackSpeed(0.75), '0.75x');
    });

    test('controller exposes the shared rate list', () {
      expect(TvPlaybackController.playbackSpeeds, <double>[
        1.0,
        1.25,
        1.5,
        2.0,
        0.75,
      ]);
    });
  });
}
