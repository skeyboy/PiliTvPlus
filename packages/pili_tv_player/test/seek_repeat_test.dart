import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_player/src/seek_repeat.dart';

void main() {
  group('TvSeekRepeat', () {
    test('a short press never seeks', () {
      fakeAsync((FakeAsync async) {
        final List<bool> seeks = <bool>[];
        final TvSeekRepeat repeat = TvSeekRepeat(
          delay: const Duration(milliseconds: 450),
          interval: const Duration(milliseconds: 300),
          onSeek: seeks.add,
        );

        repeat.start(true);
        // Released before the hold delay elapses.
        async.elapse(const Duration(milliseconds: 449));
        repeat.cancel();
        async.elapse(const Duration(seconds: 2));

        expect(seeks, isEmpty);
      });
    });

    test(
      'holding fires once after the delay, then repeats at the interval',
      () {
        fakeAsync((FakeAsync async) {
          final List<bool> seeks = <bool>[];
          final TvSeekRepeat repeat = TvSeekRepeat(
            delay: const Duration(milliseconds: 450),
            interval: const Duration(milliseconds: 300),
            onSeek: seeks.add,
          );

          repeat.start(true);

          async.elapse(const Duration(milliseconds: 449));
          expect(seeks, isEmpty);

          async.elapse(const Duration(milliseconds: 1));
          expect(seeks, <bool>[true]);

          async.elapse(const Duration(milliseconds: 300));
          expect(seeks, <bool>[true, true]);

          async.elapse(const Duration(milliseconds: 300));
          expect(seeks, <bool>[true, true, true]);

          repeat.cancel();
        });
      },
    );

    test('cancel stops every future tick', () {
      fakeAsync((FakeAsync async) {
        final List<bool> seeks = <bool>[];
        final TvSeekRepeat repeat = TvSeekRepeat(
          delay: const Duration(milliseconds: 100),
          interval: const Duration(milliseconds: 100),
          onSeek: seeks.add,
        );

        repeat.start(false);
        async.elapse(const Duration(milliseconds: 100));
        expect(seeks, <bool>[false]);

        repeat.cancel();
        expect(repeat.isActive, isFalse);
        async.elapse(const Duration(seconds: 5));
        expect(seeks, <bool>[false]);
      });
    });

    test('isActive tracks the gesture lifetime', () {
      fakeAsync((FakeAsync async) {
        final TvSeekRepeat repeat = TvSeekRepeat(onSeek: (_) {});
        expect(repeat.isActive, isFalse);

        repeat.start(true);
        expect(repeat.isActive, isTrue);

        repeat.cancel();
        expect(repeat.isActive, isFalse);
      });
    });

    test('restarting flips direction without overlapping timers', () {
      fakeAsync((FakeAsync async) {
        final List<bool> seeks = <bool>[];
        final TvSeekRepeat repeat = TvSeekRepeat(
          delay: const Duration(milliseconds: 100),
          interval: const Duration(milliseconds: 100),
          onSeek: seeks.add,
        );

        repeat.start(true);
        async.elapse(const Duration(milliseconds: 100));
        expect(seeks, <bool>[true]);

        // A new keydown for the opposite direction re-arms from scratch.
        repeat.start(false);
        async.elapse(const Duration(milliseconds: 99));
        expect(seeks, <bool>[true]);
        async.elapse(const Duration(milliseconds: 1));
        expect(seeks, <bool>[true, false]);

        repeat.cancel();
      });
    });

    test('a cancel from inside onSeek stops the repeat chain', () {
      fakeAsync((FakeAsync async) {
        late final TvSeekRepeat repeat;
        int calls = 0;
        repeat = TvSeekRepeat(
          delay: const Duration(milliseconds: 100),
          interval: const Duration(milliseconds: 100),
          onSeek: (_) {
            calls++;
            repeat.cancel(); // e.g. guard failed (overlay opened, not ready).
          },
        );

        repeat.start(true);
        async.elapse(const Duration(seconds: 2));

        expect(calls, 1);
        expect(repeat.isActive, isFalse);
      });
    });
  });
}
