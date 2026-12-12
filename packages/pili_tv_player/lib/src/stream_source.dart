/// One resolved stream: a primary URL plus its CDN mirrors.
///
/// This is the player package's *whole* view of the network. The controller
/// never calls the API itself: whoever owns the session (the detail page)
/// resolves the payload and hands it over, so the player can be driven from a
/// test or a second screen without a repository, a Dio stack or a session
/// cookie in scope.
class TvStreamSource {
  const TvStreamSource({required this.url, this.mirrors = const <String>[]});

  /// An empty source: playback cannot start.
  static const TvStreamSource empty = TvStreamSource(url: '');

  /// Primary stream URL.
  final String url;

  /// Alternative hosts for the same stream.
  ///
  /// A single CDN host can answer 403 for a perfectly valid signature, so the
  /// controller tries every mirror before it gives up.
  final List<String> mirrors;

  bool get isEmpty => url.isEmpty;

  /// Primary URL first, then the mirrors, in the order they should be tried.
  List<String> get candidates => <String>[url, ...mirrors];
}

/// Resolves a [TvStreamSource] for one video part.
///
/// Implemented by the host (`pili_tv_detail`), which is the layer that knows
/// how to talk to the API. Passing a function instead of a repository keeps
/// `pili_tv_data` out of this package's dependency graph entirely.
typedef TvStreamResolver =
    Future<TvStreamSource> Function({required String bvid, required int cid});
