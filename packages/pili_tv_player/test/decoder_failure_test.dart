import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_player/pili_tv_player.dart';

void main() {
  group('decoder failure signature', () {
    // What mpv actually prints when an Android hw decoder refuses a stream.
    const List<String> decoderFailures = <String>[
      'Could not open codec.',
      '[ffmpeg] hwaccel initialisation returned error.',
      'Failed to initialize a hardware decoder.',
      'VO: [gpu] hardware acceleration is not available',
      '[ffmpeg/video] h264_mediacodec: Failed to initialize MediaCodec.',
      'No video decoder found.',
    ];

    // The CDN failures a software retry cannot fix: these must not be treated
    // as decoder problems, or a 403 would cost a pointless second open.
    const List<String> networkFailures = <String>[
      'Failed to open https://upos-sz-mirrorcos.bilivideo.com/x.mp4: HTTP error 403',
      'Connection reset by peer',
      'Failed to resolve hostname',
      'EOF reached',
      'Cancelled',
    ];

    for (final String message in decoderFailures) {
      test('matches "$message"', () {
        expect(TvPlaybackController.looksLikeDecoderFailure(message), isTrue);
      });
    }

    for (final String message in networkFailures) {
      test('does not match "$message"', () {
        expect(TvPlaybackController.looksLikeDecoderFailure(message), isFalse);
      });
    }

    test('is case insensitive', () {
      expect(
        TvPlaybackController.looksLikeDecoderFailure('HWDec failed'),
        isTrue,
      );
    });
  });

  group('TvStreamSource', () {
    test('tries the primary URL before its mirrors', () {
      const TvStreamSource source = TvStreamSource(
        url: 'https://a/1.mp4',
        mirrors: <String>['https://b/1.mp4', 'https://c/1.mp4'],
      );
      expect(source.candidates, <String>[
        'https://a/1.mp4',
        'https://b/1.mp4',
        'https://c/1.mp4',
      ]);
    });

    test('an empty source is detected without inspecting candidates', () {
      expect(TvStreamSource.empty.isEmpty, isTrue);
      expect(const TvStreamSource(url: 'https://a/1.mp4').isEmpty, isFalse);
    });
  });
}
