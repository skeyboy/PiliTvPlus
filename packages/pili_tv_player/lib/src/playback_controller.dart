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

/// Owns a [VideoPlayerController] for one part of one video.
///
/// The controller lives outside the widget tree so switching between the
/// inline and the fullscreen presentation only re-parents the video texture
/// instead of tearing the player down and restarting playback.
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

  VideoPlayerController? _video;
  TvPlaybackStatus _status = TvPlaybackStatus.idle;
  bool _disposed = false;

  VideoPlayerController? get video => _video;

  TvPlaybackStatus get status => _status;

  bool get isReady => _video != null && _video!.value.isInitialized;

  bool get isPlaying => _video?.value.isPlaying ?? false;

  Duration get position => _video?.value.position ?? Duration.zero;

  Duration get duration => _video?.value.duration ?? Duration.zero;

  double get progress {
    final int total = duration.inMilliseconds;
    if (total <= 0) return 0;
    return (position.inMilliseconds / total).clamp(0.0, 1.0);
  }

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

  /// Pauses without toggling, used when the page is covered by another route.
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
    if (current.value.hasError && _status != TvPlaybackStatus.failed) {
      _status = TvPlaybackStatus.failed;
    }
    _notify();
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
    super.dispose();
  }
}
