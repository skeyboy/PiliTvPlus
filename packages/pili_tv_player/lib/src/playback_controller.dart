import 'package:flutter/foundation.dart';
import 'package:pili_tv_core/pili_tv_core.dart' show getIt;
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:video_player/video_player.dart';

/// Lifecycle state of one playback session.
enum TvPlaybackStatus {
  /// Nothing requested yet.
  idle,

  /// Resolving the stream URL and preparing the platform player.
  loading,

  /// Initialised and playable.
  ready,

  /// No stream could be resolved (or the platform player failed).
  failed,
}

/// Transport snapshot of one playback session.
///
/// Kept apart from [TvPlaybackStatus] on purpose: `video_player` republishes a
/// value roughly twice a second while playing, and rebuilding a control bar
/// (or, worse, the video surface) at that rate is pure waste. Widgets that only
/// care about the timeline listen to this; widgets that care about *state*
/// listen to the controller.
@immutable
class TvPlaybackProgress {
  const TvPlaybackProgress({
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.buffered = Duration.zero,
  });

  final Duration position;
  final Duration duration;
  final Duration buffered;

  /// Played fraction, `0..1`; `0` until the duration is known.
  double get fraction {
    final int total = duration.inMilliseconds;
    if (total <= 0) return 0;
    return (position.inMilliseconds / total).clamp(0.0, 1.0);
  }

  bool get isComplete => duration > Duration.zero && position >= duration;

  @override
  bool operator ==(Object other) =>
      other is TvPlaybackProgress &&
      other.position == position &&
      other.duration == duration &&
      other.buffered == buffered;

  @override
  int get hashCode => Object.hash(position, duration, buffered);
}

/// Owns a [VideoPlayerController] for one part of one video.
///
/// The controller lives outside the widget tree so switching between the
/// inline and the fullscreen presentation only re-parents the video texture
/// instead of tearing the player down and restarting playback.
///
/// Two notification channels, deliberately:
/// * [TvPlaybackController] itself (a [ChangeNotifier]) fires only when the
///   *status* or the playing flag changes — a handful of times per session.
/// * [transport] fires on every platform tick, and is the only thing the
///   progress bar and the clock listen to.
class TvPlaybackController extends ChangeNotifier {
  TvPlaybackController({required this.bvid, required this.cid});

  /// CDN URLs are only served to requests that look like the web player.
  static const Map<String, String> _headers = <String, String>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  };

  final String bvid;
  final int cid;

  /// Timeline of the current session; see the class comment.
  final ValueNotifier<TvPlaybackProgress> transport =
      ValueNotifier<TvPlaybackProgress>(const TvPlaybackProgress());

  VideoPlayerController? _video;
  TvPlaybackStatus _status = TvPlaybackStatus.idle;
  bool _disposed = false;

  /// Last playing flag seen, so [notifyListeners] only runs on real changes.
  bool _lastPlaying = false;

  VideoPlayerController? get video => _video;

  TvPlaybackStatus get status => _status;

  bool get isReady => _video != null && _video!.value.isInitialized;

  bool get isPlaying => _video?.value.isPlaying ?? false;

  Duration get position => transport.value.position;

  Duration get duration => transport.value.duration;

  double get progress => transport.value.fraction;

  /// Resolves the stream and starts playing. Safe to call more than once.
  Future<void> load() async {
    if (_disposed || _status == TvPlaybackStatus.loading) return;
    _status = TvPlaybackStatus.loading;
    _notify();

    final VideoPlayInfo info = await getIt<PiliRepository>().loadPlayInfo(
      bvid: bvid,
      cid: cid,
    );
    if (_disposed) return;
    if (info.url.isEmpty) {
      _status = TvPlaybackStatus.failed;
      _notify();
      return;
    }

    // The primary CDN and its mirrors are not equivalent: a single host can
    // answer 403 for a valid signature, so every candidate is attempted.
    final List<String> candidates = <String>[info.url, ...info.backupUrls];
    for (final String url in candidates) {
      final VideoPlayerController next = VideoPlayerController.networkUrl(
        Uri.parse(url),
        httpHeaders: _headers,
      );
      try {
        await next.initialize();
        await next.setLooping(false);
        if (_disposed) {
          await next.dispose();
          return;
        }
        _video = next..addListener(_onVideoChanged);
        _status = TvPlaybackStatus.ready;
        _lastPlaying = next.value.isPlaying;
        _syncTransport(next.value);
        await next.play();
        _notify();
        return;
      } catch (_) {
        await next.dispose();
        if (_disposed) return;
      }
    }

    _status = TvPlaybackStatus.failed;
    _notify();
  }

  void togglePlay() {
    final VideoPlayerController? current = _video;
    if (current == null || !current.value.isInitialized) return;
    if (current.value.isPlaying) {
      current.pause();
    } else {
      // Restart from the top when the user resumes a finished video.
      if (current.value.position >= current.value.duration) {
        current.seekTo(Duration.zero);
      }
      current.play();
    }
  }

  /// Pauses without toggling, used when the page is covered by another route
  /// or the app leaves the foreground.
  void pause() {
    final VideoPlayerController? current = _video;
    if (current == null) return;
    if (current.value.isPlaying) current.pause();
  }

  /// Moves [delta] from the current position, clamped to the stream bounds.
  void seekBy(Duration delta) {
    final VideoPlayerController? current = _video;
    if (current == null || !current.value.isInitialized) return;
    final Duration total = current.value.duration;
    Duration target = current.value.position + delta;
    if (target < Duration.zero) target = Duration.zero;
    if (total > Duration.zero && target > total) target = total;
    current.seekTo(target);
  }

  /// Drops the current stream and resolves it again.
  Future<void> retry() async {
    final VideoPlayerController? current = _video;
    _video = null;
    _lastPlaying = false;
    _setTransport(const TvPlaybackProgress());
    if (current != null) {
      current.removeListener(_onVideoChanged);
      await current.dispose();
    }
    _status = TvPlaybackStatus.idle;
    _notify();
    await load();
  }

  void _onVideoChanged() {
    final VideoPlayerController? current = _video;
    if (current == null) return;
    final VideoPlayerValue value = current.value;

    _syncTransport(value);

    bool stateChanged = false;
    if (value.hasError && _status != TvPlaybackStatus.failed) {
      _status = TvPlaybackStatus.failed;
      stateChanged = true;
    }
    if (value.isPlaying != _lastPlaying) {
      _lastPlaying = value.isPlaying;
      stateChanged = true;
    }
    // Buffering is intentionally not part of this: it flaps on a weak Wi-Fi
    // link and would rebuild the whole control bar each time.
    if (stateChanged) _notify();
  }

  void _syncTransport(VideoPlayerValue value) {
    _setTransport(
      TvPlaybackProgress(
        position: value.position,
        duration: value.duration,
        buffered: value.buffered.isEmpty ? Duration.zero : value.buffered.last.end,
      ),
    );
  }

  void _setTransport(TvPlaybackProgress next) {
    if (_disposed) return;
    // ValueNotifier already skips equal values; the explicit check keeps the
    // allocation out of the 2 Hz path as well.
    if (transport.value == next) return;
    transport.value = next;
  }

  void _notify() {
    if (_disposed) return;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    final VideoPlayerController? current = _video;
    _video = null;
    if (current != null) {
      current.removeListener(_onVideoChanged);
      current.dispose();
    }
    transport.dispose();
    super.dispose();
  }
}
