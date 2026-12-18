/// One resolved stream: a primary URL plus its CDN mirrors.
///
/// This is the player package's *whole* view of the network. The controller
/// never calls the API itself: whoever owns the session (the detail page)
/// resolves the payload and hands it over, so the player can be driven from a
/// test or a second screen without a repository, a Dio stack or a session
/// cookie in scope.
class TvStreamSource {
  const TvStreamSource({
    required this.url,
    this.mirrors = const <String>[],
    this.quality = 0,
    this.audioUrl = '',
    this.audioMirrors = const <String>[],
    this.isDash = false,
  });

  /// An empty source: playback cannot start.
  static const TvStreamSource empty = TvStreamSource(url: '');

  /// Primary stream URL.
  final String url;

  /// Alternative hosts for the same stream.
  ///
  /// A single CDN host can answer 403 for a perfectly valid signature, so the
  /// controller tries every mirror before it gives up.
  final List<String> mirrors;

  /// Bilibili `qn` tier actually served by the API.
  ///
  /// Reported back so the control bar shows the *real* quality after a refused
  /// tier silently steps down, rather than the tier the player asked for.
  final int quality;

  /// Separate DASH audio track. Empty for progressive MP4.
  final String audioUrl;
  final List<String> audioMirrors;

  /// True when [url] is video-only and [audioUrl] must play on a second player.
  final bool isDash;

  bool get isEmpty => url.isEmpty;

  bool get isValid => !isEmpty && (!isDash || audioUrl.isNotEmpty);

  /// Primary URL first, then the mirrors, in the order they should be tried.
  List<String> get candidates => <String>[url, ...mirrors];

  /// Audio mirrors use the same primary-first ordering as the video stream.
  List<String> get audioCandidates => <String>[audioUrl, ...audioMirrors];
}

/// Resolves a [TvStreamSource] for one video part.
///
/// Implemented by the host (`pili_tv_detail`), which is the layer that knows
/// how to talk to the API. Passing a function instead of a repository keeps
/// `pili_tv_data` out of this package's dependency graph entirely.
///
/// [quality] is the requested Bilibili `qn` tier from the quality control;
/// `null` means "pick the best available" (the default first load).
typedef TvStreamResolver =
    Future<TvStreamSource> Function({
      required String bvid,
      required int cid,
      int? quality,
    });
