import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_player/pili_tv_player.dart';

void main() {
  group('TvPlaybackProgress', () {
    test('fraction is zero until the duration is known', () {
      const TvPlaybackProgress unknown = TvPlaybackProgress(
        position: Duration(seconds: 3),
      );
      expect(unknown.fraction, 0);
    });

    test('fraction is clamped to 0..1', () {
      expect(
        const TvPlaybackProgress(
          position: Duration(seconds: 5),
          duration: Duration(seconds: 10),
        ).fraction,
        0.5,
      );
      expect(
        const TvPlaybackProgress(
          position: Duration(seconds: 20),
          duration: Duration(seconds: 10),
        ).fraction,
        1.0,
      );
    });

    test('reports completion at the end of the stream', () {
      const TvPlaybackProgress progress = TvPlaybackProgress(
        position: Duration(seconds: 10),
        duration: Duration(seconds: 10),
      );
      expect(progress.isComplete, isTrue);
    });

    // The transport is a ValueNotifier: without value equality every platform
    // tick would rebuild the progress bar even when nothing moved.
    test('values with the same timeline are equal', () {
      const TvPlaybackProgress a = TvPlaybackProgress(
        position: Duration(seconds: 1),
        duration: Duration(seconds: 10),
        buffered: Duration(seconds: 4),
      );
      const TvPlaybackProgress b = TvPlaybackProgress(
        position: Duration(seconds: 1),
        duration: Duration(seconds: 10),
        buffered: Duration(seconds: 4),
      );
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });

    test('a moved position is not equal', () {
      const TvPlaybackProgress a = TvPlaybackProgress(
        position: Duration(seconds: 1),
        duration: Duration(seconds: 10),
      );
      const TvPlaybackProgress b = TvPlaybackProgress(
        position: Duration(milliseconds: 1500),
        duration: Duration(seconds: 10),
      );
      expect(a, isNot(b));
    });
  });
}
