import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:pili_tv_platform/pili_tv_platform.dart';

import 'danmaku_overlay.dart';
import 'player_bootstrap.dart';
import 'stream_source.dart';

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
/// Kept apart from [TvPlaybackStatus] on purpose: mpv republishes a position
/// several times a second while playing, and rebuilding a control bar (or,
/// worse, the video surface) at that rate is pure waste. Widgets that only care
/// about the timeline listen to this; widgets that care about *state* listen to
/// the controller.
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

/// Owns one libmpv instance ([Player]) plus its video output for one part of
/// one video.
///
/// The controller lives outside the widget tree so switching between the
/// inline and the fullscreen presentation only re-parents the same texture
/// instead of tearing mpv down and restarting playback.
///
/// It also owns no network: the stream is resolved by [resolveStream], which
/// the host injects. The player package therefore depends on no data or API
/// layer, and a session can be driven from a test with a plain function.
///
/// Two notification channels, deliberately:
/// * [TvPlaybackController] itself (a [ChangeNotifier]) fires only when the
///   *status* or the playing flag changes — a handful of times per session.
/// * [transport] fires on every position tick, and is the only thing the
///   progress bar and the clock listen to.
///
/// Native resources are per-session, not process-wide: [dispose] tears mpv
/// down, so the decoder, its demuxer cache and its GPU surfaces are released
/// when the detail page goes away instead of accumulating across pages. That
/// is the whole point of not making this a singleton.
class TvPlaybackController extends ChangeNotifier {
  TvPlaybackController({
    required this.bvid,
    required this.cid,
    required this.resolveStream,
    this.startAt = Duration.zero,
    this.onCompleted,
  }) {
    // Bring up libmpv here, at the only place a [Player] is constructed,
    // instead of in main(): dlopen'ing the ~11 MB native library is far too
    // expensive to sit on the cold-start critical path. MediaKit's guard makes
    // this a no-op after the first session, so multi-episode navigation pays
    // nothing extra.
    ensureTvPlayerInitialized();
    _player = Player(
      configuration: const PlayerConfiguration(
        title: 'PiliTvPlus',
        // MPV logs are useful on a TV box with no debugger attached, but only
        // at error level: `info` floods logcat at frame granularity.
        logLevel: MPVLogLevel.error,
      ),
    );
    _videoController = VideoController(
      _player,
      configuration: const VideoControllerConfiguration(
        // Android decoder -> GPU path. `enableHardwareAcceleration` is what
        // sends mpv `hwdec=auto-safe` (and forces `hwdec=no` on an emulator,
        // which is why the value is not hardcoded here): `auto-safe` keeps the
        // whitelisted decoders *and* falls back to software for a codec the
        // box cannot do, so a single odd payload never kills playback. The
        // only thing it does not cover is a hw decoder that reports success
        // and then stalls — see the software retry in [_runLoad].
        enableHardwareAcceleration: true,
      ),
    );
    _tuneForDevice();
    _listen();
  }

  /// CDN URLs are only served to requests that look like the web player.
  static const Map<String, String> _headers = <String, String>{
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    'Referer': 'https://www.bilibili.com/',
  };

  /// How long a candidate URL may take to produce a frame or a duration.
  ///
  /// mpv reports a bad URL through [Player.stream.error] rather than by
  /// throwing, and it does so fast; this timeout only covers hosts that accept
  /// the connection and then stall.
  static const Duration _candidateTimeout = Duration(seconds: 15);

  /// Rates offered by the fullscreen "倍速" control, in cycle order.
  ///
  /// Shared with the pure helpers below so the control label and the value
  /// applied to mpv can never drift apart.
  static const List<double> playbackSpeeds = <double>[
    1.0,
    1.25,
    1.5,
    2.0,
    0.75,
  ];

  /// Tiers offered by the fullscreen "画质" control.
  ///
  /// 1080P is DASH (video-only stream plus a separately clocked audio player);
  /// 720P and below use progressive MP4. If DASH is refused, the resolver
  /// reports the lower tier it actually served.
  static const List<int> playbackQualities = <int>[80, 64, 32, 16];

  /// Currently loaded part. Mutable so [switchSource] can replace the stream
  /// in place without tearing down the mpv instance / texture.
  String bvid;
  int cid;

  /// Resolves the stream to play. Injected by the host so this package never
  /// reaches into the data layer; see [TvStreamResolver].
  final TvStreamResolver resolveStream;

  /// Where playback starts. Used when the detail page switches back to a video
  /// the user had already watched part of.
  Duration startAt;

  /// Fired once when this part reaches end-of-stream.
  ///
  /// The host uses it to advance to the next episode of a season. It is called
  /// from [TvPlaybackStatus.ready] only, and never on a retry, a seek back or
  /// disposal — see [_onCompleted] / [_fail].
  final VoidCallback? onCompleted;

  late final Player _player;
  late final VideoController _videoController;

  /// DASH audio runs on its own libmpv instance. The video player is the clock
  /// master; [_audioSyncTimer] corrects drift without coupling the two decoders.
  Player? _audioPlayer;
  Timer? _audioSyncTimer;
  bool _dashAudioActive = false;

  /// Set after a DASH stream failed to open in this session. The next resolve
  /// asks the host for a progressive stream instead so a CDN that rejects
  /// video-only DASH requests still plays in MP4 rather than dead-ending on
  /// the retry overlay. Cleared on explicit user actions (quality / episode /
  /// retry) so those can try DASH again.
  bool _preferProgressive = false;

  final List<StreamSubscription<Object?>> _subs =
      <StreamSubscription<Object?>>[];

  /// Timeline of the current session; see the class comment.
  final ValueNotifier<TvPlaybackProgress> transport =
      ValueNotifier<TvPlaybackProgress>(const TvPlaybackProgress());

  /// Display aspect ratio of the current stream, so the widget can letterbox
  /// without asking mpv on every build.
  final ValueNotifier<double> aspectRatio = ValueNotifier<double>(16 / 9);

  /// Decoded danmaku for the current part. Separate notifier: a late-arriving
  /// XML payload must only repaint the overlay, not the control bar.
  final ValueNotifier<List<TvDanmakuMessage>> danmakuMessages =
      ValueNotifier<List<TvDanmakuMessage>>(const <TvDanmakuMessage>[]);

  /// Danmaku is on by default, matching the web player. The toggle lives on
  /// the controller so it survives an in-place episode switch and the inline
  /// ↔ fullscreen re-parent; only a new detail page resets it.
  bool _danmakuEnabled = true;
  bool get danmakuEnabled => _danmakuEnabled;

  /// Replaces the overlay payload. Empty input simply hides the layer.
  void setDanmaku(List<TvDanmakuMessage> messages) {
    if (_disposed) return;
    danmakuMessages.value = messages;
  }

  /// Flips the danmaku switch and lets the control bar refresh its label.
  void toggleDanmaku() {
    if (_disposed) return;
    _danmakuEnabled = !_danmakuEnabled;
    _notify();
  }

  TvPlaybackStatus _status = TvPlaybackStatus.idle;
  bool _disposed = false;

  /// Last playing flag seen, so [notifyListeners] only runs on real changes.
  bool _lastPlaying = false;

  /// mpv keeps `playing == true` after end-of-file; this latches the end so the
  /// control bar can show *play* again and resuming restarts from zero.
  bool _completed = false;

  /// Rate chosen through the remote's "倍速" control.
  ///
  /// Lives on the controller (not the widget) so it survives an in-place
  /// episode switch and the inline ↔ fullscreen re-parent. mpv may reject a
  /// rate on a given stream; [_applyRate] then rolls the label back, while
  /// [_applySpeed] re-pushes the chosen rate after each new part is opened.
  double _speed = 1.0;
  double get speed => _speed;

  /// `qn` tier currently on screen, as reported by the resolver. `0` until the
  /// first stream is resolved. The quality control highlights this value.
  int _quality = 0;
  int get quality => _quality;

  /// Tier the user last asked for. Kept across episode switches so picking
  /// "480P" once stays in force for the rest of the season. `null` means the
  /// resolver picks the best tier it can.
  int? _requestedQuality;

  /// Whether a decoder error was seen during this session.
  ///
  /// Set by the error stream (see [looksLikeDecoderFailure]) and consumed by
  /// [load] to decide whether a failed open deserves a software retry.
  bool _decoderError = false;

  /// Whether the session has already spent its single software retry.
  ///
  /// Device-level, not attempt-level: once a box has failed to decode in
  /// hardware, every later attempt in this session stays in software.
  bool _decoderFallbackTried = false;

  /// Bumped on every load attempt so a stale async load (e.g. an episode that
  /// was switched away mid-resolve) cannot republish its frames over a newer
  /// source. Only the newest generation is allowed to touch player state.
  int _loadGeneration = 0;

  /// Passed to [Video]; owns the texture this controller feeds.
  VideoController get videoController => _videoController;

  TvPlaybackStatus get status => _status;

  bool get isReady => _status == TvPlaybackStatus.ready;

  bool get isPlaying =>
      _status == TvPlaybackStatus.ready && !_completed && _player.state.playing;

  Duration get position => transport.value.position;

  Duration get duration => transport.value.duration;

  double get progress => transport.value.fraction;

  /// Resolves the stream and starts playing. Safe to call more than once.
  Future<void> load() async {
    if (_disposed || _status == TvPlaybackStatus.loading) return;
    await _runLoad();
  }

  /// Replaces the loaded part **in place**, without tearing down mpv or its
  /// texture. This is the seam the detail page uses for one-click episode
  /// switching: the picture surface is re-parented nowhere and no new
  /// [Player] is allocated — only the stream behind it changes.
  ///
  /// The previous part is stopped immediately (audio included), the timeline
  /// / aspect are reset so no stale frame leaks into the new part, and the
  /// decoder fallback budget starts over for the new source. A [load] already
  /// in flight is invalidated by the generation guard in [_runLoad], so rapid
  /// remote taps cannot let an older resolve overwrite the newest selection.
  Future<void> switchSource({
    required String bvid,
    required int cid,
    Duration startAt = Duration.zero,
  }) async {
    if (_disposed) return;
    if (bvid == this.bvid && cid == this.cid && isReady) return;
    await _stopPlayback();
    if (_disposed) return;
    this.bvid = bvid;
    this.cid = cid;
    this.startAt = startAt;
    _decoderFallbackTried = false;
    _decoderError = false;
    _completed = false;
    _lastPlaying = false;
    _preferProgressive = false;
    // The next part's danmaku is loaded by the host; do not paint the old
    // part's comments over the new picture in the meantime.
    danmakuMessages.value = const <TvDanmakuMessage>[];
    _setTransport(const TvPlaybackProgress());
    aspectRatio.value = 16 / 9;
    await _runLoad();
  }

  /// Switches the stream to [quality] **in place**, keeping the viewer at the
  /// same moment of the video.
  ///
  /// Unlike [switchSource] this stays on the same part, so the current
  /// position is captured before the stream is stopped and restored via
  /// [startAt] on the new one. The requested tier is remembered so it also
  /// applies to later episodes of the same season. The generation guard in
  /// [_runLoad] makes rapid tier taps safe: only the last resolve wins.
  Future<void> switchQuality(int quality) async {
    if (_disposed || !playbackQualities.contains(quality)) return;
    // Picking the tier already on screen is a no-op. Compare against the tier
    // actually served, not the requested one: a refused request steps down,
    // and tapping that tier again (e.g. after signing in) must retry it.
    if (isReady && quality == _quality) return;
    final Duration resumeAt = position;
    _requestedQuality = quality;
    await _stopPlayback();
    if (_disposed) return;
    _decoderFallbackTried = false;
    _decoderError = false;
    _completed = false;
    _lastPlaying = false;
    _preferProgressive = false;
    _setTransport(const TvPlaybackProgress());
    aspectRatio.value = 16 / 9;
    startAt = resumeAt;
    await _runLoad();
  }

  Future<void> _stopPlayback() async {
    _audioSyncTimer?.cancel();
    _audioSyncTimer = null;
    _dashAudioActive = false;
    await _player.stop();
    final Player? audio = _audioPlayer;
    if (audio != null) await audio.stop();
  }

  Player _ensureAudioPlayer() {
    final Player? existing = _audioPlayer;
    if (existing != null) return existing;
    final Player created = Player(
      configuration: const PlayerConfiguration(
        title: 'PiliTvPlus Audio',
        logLevel: MPVLogLevel.error,
      ),
    );
    _audioPlayer = created;
    return created;
  }

  /// Opens every usable video/audio mirror pair. A DASH pair is successful
  /// only when both players can resolve it; otherwise the caller can fall back
  /// to another CDN or to the repository's progressive stream.
  Future<bool> _openDashSource(TvStreamSource source) async {
    final Duration? start = startAt > Duration.zero ? startAt : null;
    for (final String videoUrl in source.candidates) {
      final bool videoOpened = await _openCandidate(videoUrl, start: start);
      if (_disposed) return false;
      if (!videoOpened) {
        await _player.stop();
        continue;
      }
      final Player audio = _ensureAudioPlayer();
      for (final String audioUrl in source.audioCandidates) {
        final bool audioOpened = await _openAudioCandidate(
          audio,
          audioUrl,
          start,
        );
        if (_disposed) return false;
        if (audioOpened) return true;
        await audio.stop();
      }
      await _player.stop();
    }
    return false;
  }

  Future<bool> _openAudioCandidate(
    Player audio,
    String url,
    Duration? start,
  ) async {
    final Completer<bool> settled = Completer<bool>();
    void settle(bool ok) {
      if (!settled.isCompleted) settled.complete(ok);
    }

    final List<StreamSubscription<Object?>> watchers =
        <StreamSubscription<Object?>>[
          audio.stream.error.listen((String _) => settle(false)),
          audio.stream.duration.listen((Duration value) {
            if (value > Duration.zero) settle(true);
          }),
        ];
    try {
      await audio.open(
        Media(url, httpHeaders: _headers, start: start),
        play: false,
      );
      return await settled.future.timeout(
        _candidateTimeout,
        onTimeout: () => false,
      );
    } catch (_) {
      return false;
    } finally {
      for (final StreamSubscription<Object?> sub in watchers) {
        await sub.cancel();
      }
    }
  }

  /// Keeps the DASH audio follower within 750ms of the video clock. The
  /// tolerance avoids constant seeks on ordinary network jitter while still
  /// correcting drift that would become visible lip-sync error.
  void _startAudioSync() {
    _audioSyncTimer?.cancel();
    _audioSyncTimer = null;
    if (!_dashAudioActive || _audioPlayer == null) return;
    _audioSyncTimer = Timer.periodic(const Duration(seconds: 1), (Timer _) {
      final Player? audio = _audioPlayer;
      if (_disposed || !_dashAudioActive || audio == null || !isReady) return;
      final Duration master = _player.state.position;
      final Duration follower = audio.state.position;
      if ((follower - master).abs() > const Duration(milliseconds: 750)) {
        unawaited(audio.seek(master));
      }
      if (_player.state.playing && !audio.state.playing) {
        unawaited(audio.play());
      } else if (!_player.state.playing && audio.state.playing) {
        unawaited(audio.pause());
      }
    });
  }

  /// Seeks to [target] after mpv has published a usable duration.
  ///
  /// mpv clamps a seek to zero when issued before the stream's duration is
  /// known, which used to reset quality switches and episode resumes to the
  /// first frame. Wait for a real duration (bounded by a deadline, so a stream
  /// that never reports one cannot hang playback), then seek exactly once.
  /// [stale] is checked after the wait so a newer source wins the race.
  Future<void> _seekWhenReady(Duration target, bool Function() stale) async {
    final Duration known = _player.state.duration;
    if (known < target) {
      final Completer<void> ready = Completer<void>();
      final Timer deadline = Timer(const Duration(seconds: 2), () {
        if (!ready.isCompleted) ready.complete();
      });
      late final StreamSubscription<Duration> sub;
      sub = _player.stream.duration.listen((Duration value) {
        if (value >= target && !ready.isCompleted) ready.complete();
      });
      await ready.future;
      await sub.cancel();
      deadline.cancel();
    }
    if (stale()) return;
    await _player.seek(target);
  }

  /// One attempt: resolve, then open candidates until one produces a frame.
  ///
  /// Split out from [load] because the software fallback has to run a *second*
  /// pass, and re-entering through [load] would be blocked by its own
  /// "already loading" guard.
  Future<void> _runLoad() async {
    final int generation = ++_loadGeneration;
    bool stale() => _disposed || generation != _loadGeneration;

    _status = TvPlaybackStatus.loading;
    _completed = false;
    _decoderError = false;
    _notify();

    TvStreamSource source;
    try {
      // After a DASH open failure in this session, ask for 720P: the host
      // serves that tier as progressive MP4 (`fnval=0`), which needs only the
      // video player. `quality` 64 is below every DASH tier.
      source = await resolveStream(
        bvid: bvid,
        cid: cid,
        quality: _preferProgressive ? 64 : _requestedQuality,
      );
    } catch (_) {
      // A resolver that throws (offline, 412, expired cookie) is a failure of
      // this session, not of the app: surface it as the retry overlay instead
      // of an unhandled async error.
      if (stale()) return;
      _fail();
      return;
    }
    if (stale()) return;
    if (!source.isValid) {
      _fail();
      return;
    }

    // The primary CDN and its mirrors are not equivalent: a single host can
    // answer 403 for a valid signature, so every candidate is attempted.
    // Pass startAt into Media itself: mpv honours `start` while opening, which
    // is far more reliable than seeking after an open whose duration has not
    // been published yet.
    bool opened = false;
    if (source.isDash) {
      opened = await _openDashSource(source);
    } else {
      for (final String url in source.candidates) {
        opened = await _openCandidate(
          url,
          start: startAt > Duration.zero ? startAt : null,
        );
        if (stale()) return;
        if (opened) break;
        await _player.stop();
        if (stale()) return;
      }
    }
    if (stale()) return;
    if (!opened) {
      await _stopPlayback();
      if (stale()) return;
      // A DASH pair that cannot open (CDN rejects the video-only request, or
      // the audio instance fails) must not strand the viewer: fall back once
      // to the progressive MP4 stream and report the tier it actually serves.
      if (source.isDash && !_preferProgressive) {
        _preferProgressive = true;
        await _runLoad();
        return;
      }
    } else {
      _status = TvPlaybackStatus.ready;
      _completed = false;
      _lastPlaying = false;
      _dashAudioActive = source.isDash;
      // Report the tier actually served, not the one requested: a refused
      // VIP tier steps down in the repository, and the label must follow.
      _quality = source.quality;
      if (source.isDash) {
        await Future.wait<void>(<Future<void>>[
          _player.play(),
          _audioPlayer!.play(),
        ]);
      } else {
        await _player.play();
      }
      if (stale()) return;
      // Media.start already positions mpv at the resume point while opening.
      // Keep a bounded post-open correction for builds that ignore `start` and
      // begin at zero; harmless otherwise (position is already at target).
      if (startAt > Duration.zero &&
          _player.state.position < startAt - const Duration(seconds: 2)) {
        await _seekWhenReady(startAt, stale);
        if (stale()) return;
      }
      // mpv reapplies its defaults on every `open`, including the in-place
      // episode switch, so a speed chosen on part 1 would silently reset to
      // 1.0 on part 2. Re-push the user's rate after each successful open.
      await _applySpeed();
      if (stale()) return;
      _startAudioSync();
      // `playing` is re-read after play() so the first notify carries the real
      // flag instead of the pre-play default.
      _lastPlaying = _player.state.playing;
      _notify();
      return;
    }

    // Nothing played. If mpv blamed the decoder rather than the network, try
    // the same stream once in software before showing the retry overlay: a hw
    // decoder that reports success and then stalls is the single most common
    // way cheap TV silicon fails, and `auto-safe` cannot detect it.
    if (_decoderError && !_decoderFallbackTried) {
      _decoderFallbackTried = true;
      _decoderError = false;
      if (kDebugMode) {
        debugPrint('[pili_tv] hardware decode failed, retrying in software');
      }
      await _setHwdec('no');
      if (stale()) return;
      _status = TvPlaybackStatus.idle;
      await _runLoad();
      return;
    }

    _fail();
  }

  /// Lowers (never raises) mpv's `hwdec` for the rest of the session.
  ///
  /// Runtime-changeable, so it takes effect on the next `open` without
  /// rebuilding the [VideoController] and its texture. A backend that rejects
  /// the property leaves playback to fail normally rather than throwing here.
  Future<void> _setHwdec(String mode) async {
    final PlatformPlayer? platform = _player.platform;
    if (platform is! NativePlayer) return;
    try {
      await platform.setProperty('hwdec', mode);
    } catch (_) {
      // Nothing to do: the retry will simply fail again and _fail() runs.
    }
  }

  /// Whether an mpv error message blames the decoder instead of the network.
  ///
  /// mpv only forwards error-level logs here, so this is a narrowing on top of
  /// "something went wrong", matching the shapes an Android hw decoder
  /// produces (MediaCodec setup, ffmpeg hwaccel init) and deliberately not
  /// matching the CDN failures (403/404, connection reset) that a software
  /// retry cannot fix.
  @visibleForTesting
  static bool looksLikeDecoderFailure(String message) {
    final String text = message.toLowerCase();
    const List<String> signatures = <String>[
      'hwdec',
      'hwaccel',
      'hardware decoder',
      'hardware acceleration',
      'mediacodec',
      'could not open codec',
      'failed to initialize a decoder',
      'no video decoder',
    ];
    return signatures.any(text.contains);
  }

  /// Advances the playback rate to the next entry in [playbackSpeeds].
  ///
  /// A no-op while loading/failed: the remote's speed control is hidden in
  /// those states anyway, and applying a rate before mpv has opened a stream
  /// would be lost on the next `open`.
  void cycleSpeed() {
    if (_status != TvPlaybackStatus.ready) return;
    final int index = playbackSpeeds.indexOf(_speed);
    final double next = playbackSpeeds[(index + 1) % playbackSpeeds.length];
    // Commit optimistically so rapid OK presses each advance one step: waiting
    // for mpv's Future would make a second press read the stale rate and stall.
    final double previous = _speed;
    _speed = next;
    _notify();
    unawaited(_applyRate(next, rollbackTo: previous));
  }

  /// Pushes [value] to mpv, reverting the label if mpv rejects the rate.
  Future<void> _applyRate(double value, {required double rollbackTo}) async {
    try {
      await _player.setRate(value);
      final Player? audio = _audioPlayer;
      if (_dashAudioActive && audio != null) await audio.setRate(value);
    } catch (_) {
      // Only roll back if no later press has already advanced past this value.
      if (!_disposed && _speed == value) {
        _speed = rollbackTo;
        _notify();
      }
    }
  }

  /// Re-applies the chosen rate after a stream (re)open. Failure is ignored:
  /// playback itself is already usable, only the rate falls back to mpv's.
  Future<void> _applySpeed() async {
    if (_speed == 1.0) return;
    try {
      await _player.setRate(_speed);
      final Player? audio = _audioPlayer;
      if (_dashAudioActive && audio != null) await audio.setRate(_speed);
    } catch (_) {
      // Keep playing at the default rate rather than failing the stream.
    }
  }

  void togglePlay() {
    if (_status != TvPlaybackStatus.ready) return;
    final Player? audio = _audioPlayer;
    if (isPlaying) {
      _player.pause();
      if (_dashAudioActive) audio?.pause();
      return;
    }
    final Duration total = _player.state.duration;
    if (_completed ||
        (total > Duration.zero &&
            _player.state.position >=
                total - const Duration(milliseconds: 500))) {
      _completed = false;
      _player.seek(Duration.zero);
      if (_dashAudioActive) audio?.seek(Duration.zero);
    }
    _player.play();
    if (_dashAudioActive) audio?.play();
  }

  /// Pauses without toggling, used when the page is covered by another route
  /// or the app leaves the foreground.
  void pause() {
    if (_status != TvPlaybackStatus.ready) return;
    if (_player.state.playing) _player.pause();
    final Player? audio = _audioPlayer;
    if (_dashAudioActive && (audio?.state.playing ?? false)) audio?.pause();
  }

  /// Moves [delta] from the current position, clamped to the stream bounds.
  void seekBy(Duration delta) {
    if (_status != TvPlaybackStatus.ready) return;
    final Duration total = _player.state.duration;
    Duration target = _player.state.position + delta;
    if (target < Duration.zero) target = Duration.zero;
    if (total > Duration.zero && target > total) target = total;
    _completed = false;
    _player.seek(target);
    final Player? audio = _audioPlayer;
    if (_dashAudioActive) audio?.seek(target);
  }

  /// Drops the current stream and resolves it again.
  Future<void> retry() async {
    _lastPlaying = false;
    _completed = false;
    _preferProgressive = false;
    _setTransport(const TvPlaybackProgress());
    aspectRatio.value = 16 / 9;
    await _stopPlayback();
    if (_disposed) return;
    _status = TvPlaybackStatus.idle;
    _notify();
    await load();
  }

  /// Opens one candidate and waits until mpv either produces a frame or a
  /// duration (success) or reports an error (failure).
  ///
  /// The subscriptions are per-candidate so a stale error from a previous host
  /// cannot fail the next attempt.
  Future<bool> _openCandidate(String url, {Duration? start}) async {
    final Completer<bool> settled = Completer<bool>();
    void settle(bool ok) {
      if (!settled.isCompleted) settled.complete(ok);
    }

    final List<StreamSubscription<Object?>> watchers =
        <StreamSubscription<Object?>>[
          _player.stream.error.listen((String _) => settle(false)),
          _player.stream.duration.listen((Duration d) {
            if (d > Duration.zero) settle(true);
          }),
          _player.stream.videoParams.listen((VideoParams p) {
            if ((p.w ?? 0) > 0 && (p.h ?? 0) > 0) settle(true);
          }),
        ];

    try {
      await _player.open(
        Media(url, httpHeaders: _headers, start: start),
        play: false,
      );
      return await settled.future.timeout(
        _candidateTimeout,
        onTimeout: () => false,
      );
    } catch (_) {
      return false;
    } finally {
      for (final StreamSubscription<Object?> sub in watchers) {
        await sub.cancel();
      }
    }
  }

  /// Sizes mpv's caches from the host's memory tier.
  ///
  /// mpv ships desktop defaults: a forward demuxer cache large enough to hold
  /// minutes of a high-bitrate stream. On a 1 GB TV box that cache is the
  /// single biggest native allocation behind the decoder, and it is the one
  /// that turns a `pipelineFull` warning into a stall. A short cache still
  /// absorbs normal Wi-Fi jitter.
  void _tuneForDevice() {
    final PlatformPlayer? platform = _player.platform;
    if (platform is! NativePlayer) return;

    final TvDeviceTier tier = TvPlatform.profile.tier;
    final String forward = switch (tier) {
      TvDeviceTier.low => '12MiB',
      TvDeviceTier.mid => '24MiB',
      TvDeviceTier.high => '48MiB',
    };
    final String backward = switch (tier) {
      TvDeviceTier.low => '4MiB',
      TvDeviceTier.mid => '8MiB',
      TvDeviceTier.high => '16MiB',
    };
    // Forward cache expressed in *time* as well, so a short clip cannot be
    // cached as if it were a feature film.
    final String cacheSecs = switch (tier) {
      TvDeviceTier.low => '20',
      TvDeviceTier.mid => '40',
      TvDeviceTier.high => '60',
    };

    for (final MapEntry<String, String> option in <String, String>{
      'demuxer-max-bytes': forward,
      'demuxer-max-back-bytes': backward,
      'cache-secs': cacheSecs,
      // Keeps the guest Wi-Fi path honest: idle network reads do not keep the
      // radio awake while paused.
      'cache-pause-initial': 'yes',
    }.entries) {
      // Runtime properties can be rejected by an mpv build (or be unknown on
      // the web backend); a rejected tuning knob must never break playback.
      unawaited(
        platform
            .setProperty(option.key, option.value)
            .catchError((Object _) {}),
      );
    }
  }

  void _listen() {
    _subs.addAll(<StreamSubscription<Object?>>[
      _player.stream.position.listen(_onPosition),
      _player.stream.duration.listen(_onDuration),
      _player.stream.buffer.listen(_onBuffer),
      _player.stream.playing.listen(_onPlaying),
      _player.stream.completed.listen(_onCompleted),
      _player.stream.videoParams.listen(_onVideoParams),
      // Only a *loading* failure is a real failure: once ready, mpv retries
      // network reads internally and emits transient errors that would
      // otherwise flash the retry overlay over playable video.
      _player.stream.error.listen((String message) {
        if (looksLikeDecoderFailure(message)) _decoderError = true;
        if (_status != TvPlaybackStatus.loading) return;
        // A decoder error while a software retry is still available is not
        // final: [_runLoad] owns the decision, so the overlay never flashes
        // between the hw attempt and the sw one.
        if (_decoderError && !_decoderFallbackTried) return;
        _fail();
      }),
    ]);
  }

  void _onPosition(Duration value) {
    final TvPlaybackProgress current = transport.value;
    if (current.position == value) return;
    _setTransport(
      TvPlaybackProgress(
        position: value,
        duration: current.duration,
        buffered: current.buffered,
      ),
    );
  }

  void _onDuration(Duration value) {
    final TvPlaybackProgress current = transport.value;
    if (current.duration == value) return;
    _setTransport(
      TvPlaybackProgress(
        position: current.position,
        duration: value,
        buffered: current.buffered,
      ),
    );
  }

  void _onBuffer(Duration value) {
    final TvPlaybackProgress current = transport.value;
    if (current.buffered == value) return;
    _setTransport(
      TvPlaybackProgress(
        position: current.position,
        duration: current.duration,
        buffered: value,
      ),
    );
  }

  void _onPlaying(bool value) {
    // Buffering is intentionally not part of this: it flaps on a weak Wi-Fi
    // link and would rebuild the whole control bar each time.
    if (value == _lastPlaying) return;
    _lastPlaying = value;
    _notify();
  }

  void _onCompleted(bool value) {
    if (value == _completed) return;
    _completed = value;
    _notify();
    // Only the transition into completion advances a season. `_runLoad` /
    // `retry` / `togglePlay` reset `_completed`, so each part fires once.
    if (value && !_disposed) {
      final Player? audio = _audioPlayer;
      if (_dashAudioActive && (audio?.state.playing ?? false)) audio?.pause();
      onCompleted?.call();
    }
  }

  void _onVideoParams(VideoParams params) {
    final int width = params.w ?? 0;
    final int height = params.h ?? 0;
    if (width <= 0 || height <= 0) return;
    final double ratio = width / height;
    if (ratio == aspectRatio.value) return;
    aspectRatio.value = ratio;
  }

  void _fail() {
    if (_disposed) return;
    _status = TvPlaybackStatus.failed;
    _notify();
  }

  void _setTransport(TvPlaybackProgress next) {
    if (_disposed) return;
    // ValueNotifier already skips equal values; the explicit check keeps the
    // allocation out of the per-tick path as well.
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
    _audioSyncTimer?.cancel();
    _audioSyncTimer = null;
    for (final StreamSubscription<Object?> sub in _subs) {
      unawaited(sub.cancel());
    }
    _subs.clear();
    transport.dispose();
    aspectRatio.dispose();
    danmakuMessages.dispose();
    final Player? audio = _audioPlayer;
    _audioPlayer = null;
    if (audio != null) {
      unawaited(audio.stop().whenComplete(audio.dispose));
    }
    // Releases the decoder, the demuxer cache and the texture.
    unawaited(_player.dispose());
    super.dispose();
  }
}

/// Index of [speed] in [TvPlaybackController.playbackSpeeds], or -1 when the
/// rate is unknown (e.g. a stream that reset mpv to a rate we never offered).
int playbackSpeedIndex(double speed) =>
    TvPlaybackController.playbackSpeeds.indexOf(speed);

/// The rate after [current] in the cycle, wrapping to 1.0 at the end.
///
/// An unknown current rate falls back to 1.0 rather than jumping into the
/// middle, so an unexpected mpv value still leads to a predictable press.
double nextPlaybackSpeed(double current) {
  final List<double> speeds = TvPlaybackController.playbackSpeeds;
  final int index = speeds.indexOf(current);
  return speeds[(index + 1) % speeds.length];
}

/// Compact control-bar label for a rate, with no trailing zeros: `1.0` → `1x`,
/// `1.25` → `1.25x`. Pure so the label is covered by a unit test.
String formatPlaybackSpeed(double speed) {
  final String value = speed == speed.roundToDouble()
      ? speed.toStringAsFixed(0)
      : speed.toString();
  return '${value}x';
}

/// Compact control-bar label for a Bilibili `qn` tier: `64` → `720P`.
///
/// Only the progressive tiers the player can deliver have a label; an unknown
/// tier renders as `Auto` rather than a misleading number. Pure for tests.
String formatPlaybackQuality(int quality) => switch (quality) {
  80 => '1080P',
  64 => '720P',
  32 => '480P',
  16 => '360P',
  _ => 'Auto',
};
