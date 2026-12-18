import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_player/pili_tv_player.dart';

void main() {
  const List<TvDanmakuMessage> messages = <TvDanmakuMessage>[
    TvDanmakuMessage(at: Duration(seconds: 1), text: 'a'),
    TvDanmakuMessage(at: Duration(seconds: 3), text: 'b'),
    TvDanmakuMessage(at: Duration(seconds: 5), text: 'c', mode: 4),
  ];

  group('danmaku messages', () {
    test('Bili modes map to scrolling / pinned placement', () {
      expect(messages[0].isPinned, isFalse);
      expect(messages[2].isPinned, isTrue);
      expect(messages[2].isTop, isFalse);
      expect(
        const TvDanmakuMessage(at: Duration.zero, text: 'top', mode: 5).isTop,
        isTrue,
      );
    });

    test('value equality keeps the painter cache stable', () {
      expect(
        const TvDanmakuMessage(at: Duration(seconds: 1), text: 'a'),
        messages[0],
      );
      expect(
        const TvDanmakuMessage(at: Duration(seconds: 1), text: 'a').hashCode,
        messages[0].hashCode,
      );
    });
  });

  group('visible window', () {
    test('starts at the first comment at or after the window', () {
      expect(danmakuStartIndex(messages, Duration.zero), 0);
      expect(danmakuStartIndex(messages, const Duration(seconds: 3)), 1);
      expect(danmakuStartIndex(messages, const Duration(seconds: 4)), 2);
    });

    test('an empty list and a past-the-end window stay in range', () {
      expect(danmakuStartIndex(const <TvDanmakuMessage>[], Duration.zero), 0);
      expect(danmakuStartIndex(messages, const Duration(seconds: 30)), 3);
    });
  });
}
