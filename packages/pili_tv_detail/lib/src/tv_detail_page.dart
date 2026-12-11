library;

import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_player/pili_tv_player.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

import 'detail_routes.gr.dart';
import 'providers/detail_provider.dart';

/// Full-screen TV video detail page.
@RoutePage()
class TvDetailPage extends ConsumerStatefulWidget {
  const TvDetailPage({super.key, @PathParam() required this.bvid});

  final String bvid;

  @override
  ConsumerState<TvDetailPage> createState() => _TvDetailPageState();
}

class _TvDetailPageState extends ConsumerState<TvDetailPage>
    with WidgetsBindingObserver {
  /// Four columns, the same card rail density used by the rest of the app.
  static const int _relatedColumns = 4;

  /// Width / height of one related cell. Fixed: a wrapping title or a cover
  /// that finishes loading must never change the cell size.
  static const double _relatedCellAspectRatio = 0.9;

  static const double _relatedSpacing = TvSpacing.md;

  /// Gap TvGrid keeps inside its own viewport. The rail height below has to
  /// reserve it as well, because the grid clips at that inset.
  static const double _gridEdgeInset = 8;

  final FocusNode _backFocusNode = FocusNode(debugLabel: 'TvDetail-back');

  /// Inline player controls; also the focus target restored after fullscreen.
  final FocusNode _playerFocusNode = FocusNode(debugLabel: 'TvDetail-player');

  /// Fullscreen player controls.
  final FocusNode _fullscreenFocusNode = FocusNode(
    debugLabel: 'TvDetail-fullscreen',
  );

  /// Playback lives in the page state so toggling fullscreen re-parents the
  /// same platform texture instead of restarting from the first frame.
  TvPlaybackController? _playback;

  bool _fullscreen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  /// Leaving the foreground stops playback.
  ///
  /// ExoPlayer keeps decoding into its surface while the activity is paused,
  /// so a home-button press used to leave audio playing (and the decoder
  /// holding memory) behind the launcher. Resuming is deliberately manual:
  /// re-opening the app should not blast audio from a page the user left.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) return;
    _playback?.pause();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _backFocusNode.dispose();
    _playerFocusNode.dispose();
    _fullscreenFocusNode.dispose();
    _playback?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<VideoDetailModel> detail = ref.watch(
      detailProvider(widget.bvid),
    );

    final VideoDetailModel? model = detail.value;
    if (_fullscreen && model != null && _playback != null) {
      return _buildFullscreen(model);
    }

    return Scaffold(
      body: SafeArea(
        child: DecoratedBox(
          decoration: const BoxDecoration(color: TvPalette.background),
          child: Padding(
            padding: const EdgeInsets.all(TvSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _buildHeader(detail),
                const SizedBox(height: TvSpacing.lg),
                Expanded(child: _buildContent(detail)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Full-bleed playback. Back returns to the detail layout instead of leaving
  /// the page, which is what a remote expects from a player overlay.
  Widget _buildFullscreen(VideoDetailModel model) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: TvBackScope(
        onBack: () {
          _exitFullscreen();
          return true;
        },
        child: TvVideoPlayer(
          controller: _playback!,
          posterUrl: model.coverUrl,
          fullscreen: true,
          primaryFocusNode: _fullscreenFocusNode,
          onToggleFullscreen: _exitFullscreen,
        ),
      ),
    );
  }

  void _enterFullscreen() {
    if (!mounted) return;
    setState(() => _fullscreen = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _fullscreenFocusNode.requestFocus();
    });
  }

  void _exitFullscreen() {
    if (!mounted) return;
    setState(() => _fullscreen = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _playerFocusNode.requestFocus();
    });
  }

  /// Creates (and starts) the playback session for [model], once per part.
  ///
  /// Called from the data branch of the page body, so it stays guarded: it only
  /// allocates when the part actually changed, and it defers both `load()` and
  /// the previous controller's disposal to the next frame.
  void _ensurePlayback(VideoDetailModel model) {
    final TvPlaybackController? current = _playback;
    if (current != null && current.bvid == model.bvid && current.cid == model.cid) {
      return;
    }
    final TvPlaybackController next = TvPlaybackController(
      bvid: model.bvid,
      cid: model.cid,
    );
    _playback = next;
    if (current != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => current.dispose());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _playback != next) return;
      next.load();
    });
  }

  /// Detail-specific labels are not in the shared slang catalog yet; keep
  /// them local and locale-aware instead of touching core translations.
  _DetailLabels get _labels =>
      _DetailLabels(LocaleSettings.currentLocale == AppLocale.zhCn);

  Widget _buildHeader(AsyncValue<VideoDetailModel> detail) {
    final String? title = detail.value?.title.trim();
    final TextStyle? titleStyle = Theme.of(context).textTheme.headlineMedium
        ?.copyWith(color: TvPalette.onBackground, fontWeight: FontWeight.w700);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        // Geometric focus sends Right past the control bar (its first buttons
        // sit to the *left* of this button), so the header hands the remote
        // straight to the player instead of jumping into the rail below.
        Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onKeyEvent: (FocusNode node, KeyEvent event) {
            if (event is KeyUpEvent) return KeyEventResult.ignored;
            if (event.logicalKey != LogicalKeyboardKey.arrowRight) {
              return KeyEventResult.ignored;
            }
            if (!_backFocusNode.hasFocus || _playerFocusNode.context == null) {
              return KeyEventResult.ignored;
            }
            _playerFocusNode.requestFocus();
            return KeyEventResult.handled;
          },
          child: TvFocusable(
            focusNode: _backFocusNode,
            autofocus: true,
            onActivate: () => context.router.pop(),
            child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: TvSpacing.md,
              vertical: TvSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: TvPalette.surfaceRaised,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: TvPalette.outline),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.arrow_back_rounded,
                  size: 20,
                  color: TvPalette.onBackground,
                ),
                const SizedBox(width: TvSpacing.sm),
                Text(
                  _labels.back,
                  style: const TextStyle(
                    color: TvPalette.onBackground,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: TvSpacing.lg),
        Expanded(
          child: Text(
            (title == null || title.isEmpty) ? _labels.detail : title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: titleStyle,
          ),
        ),
      ],
    );
  }

  Widget _buildContent(AsyncValue<VideoDetailModel> detail) {
    return detail.when(
      skipLoadingOnRefresh: false,
      loading: () => _buildState(Icons.hourglass_top, t.common.loading),
      error: (Object error, StackTrace stackTrace) => _buildState(
        Icons.error_outline,
        t.common.error,
        action: _buildRetry(),
      ),
      data: (VideoDetailModel model) {
        _ensurePlayback(model);
        if (model.title.trim().isEmpty && model.coverUrl.trim().isEmpty) {
          return _buildState(Icons.video_library_outlined, _labels.emptyDetail);
        }
        return LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            // Derived from width only, never from the leftover height, so the
            // rail keeps the same size for the whole lifetime of the page.
            // The rail must stay one row tall, but never at the price of the
            // player: on a 1080x614 TV the natural row height would leave the
            // video a few dozen pixels.
            final double relatedHeight = _railHeight(
              constraints.maxWidth,
              constraints.maxHeight,
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Absorbs whatever is left after the fixed-height rail below.
                Expanded(child: _buildOverview(model)),
                const SizedBox(height: TvSpacing.lg),
                TvSectionHeader(title: _labels.related),
                SizedBox(
                  height: relatedHeight,
                  child: _buildRelated(
                    model.related,
                    constraints.maxWidth,
                    relatedHeight,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  /// Height of the related rail for a viewport of [width] logical pixels.
  ///
  /// The rail is exactly one full row of cells plus the grid's own edge inset
  /// and one extra spacing stride. Guessing the row height instead (or letting
  /// a flex share decide it) both re-flows the row whenever a cell measures
  /// differently; the extra stride additionally keeps the focused row on the
  /// grid's own scroll offset so it settles in place instead of drifting.
  /// Share of the content box the related rail may occupy at most.
  static const double _railHeightFactor = 0.34;

  double _railHeight(double width, double height) {
    final double natural = _relatedHeight(width);
    final double cap = math.max(120, height * _railHeightFactor);
    return math.min(natural, cap);
  }

  /// Width / height of one related cell so a row fills [railHeight] exactly.
  double _relatedCellRatio(double width, double railHeight) {
    final double contentWidth = math.max(0.0, width - 2 * _gridEdgeInset);
    final double cellWidth = math.max(
      1.0,
      (contentWidth - (_relatedColumns - 1) * _relatedSpacing) /
          _relatedColumns,
    );
    // Only one spacing stride is subtracted: TvGrid already reserves the row
    // gap, and the card needs a couple of pixels more than the bare row to
    // keep its two-line title from overflowing.
    final double cellHeight = math.max(
      1.0,
      railHeight - 2 * _gridEdgeInset - _relatedSpacing,
    );
    return cellWidth / cellHeight;
  }

  double _relatedHeight(double width) {
    final double contentWidth = math.max(0.0, width - 2 * _gridEdgeInset);
    final double cellWidth = math.max(
      1.0,
      (contentWidth - (_relatedColumns - 1) * _relatedSpacing) /
          _relatedColumns,
    );
    return cellWidth / _relatedCellAspectRatio +
        2 * _gridEdgeInset +
        2 * _relatedSpacing;
  }

  Widget _buildOverview(VideoDetailModel detail) {
    final ThemeData theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          flex: 3,
          child: _buildPlayer(detail),
        ),
        const SizedBox(width: TvSpacing.lg),
        Expanded(
          flex: 2,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _buildMeta(
                  Icons.person_outline,
                  _labels.author,
                  detail.author.trim().isEmpty
                      ? t.video.unknownAuthor
                      : detail.author,
                ),
                _buildMeta(
                  Icons.play_arrow_outlined,
                  _labels.views,
                  t.video.views(count: detail.viewCount),
                ),
                _buildMeta(
                  Icons.subtitles_outlined,
                  _labels.danmaku,
                  t.video.danmaku(count: detail.danmakuCount),
                ),
                _buildMeta(
                  Icons.thumb_up_outlined,
                  _labels.likes,
                  '${detail.likeCount}',
                ),
                _buildMeta(
                  Icons.schedule_outlined,
                  _labels.duration,
                  _formatDuration(detail.durationSeconds),
                ),
                const SizedBox(height: TvSpacing.md),
                Text(
                  _labels.description,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: TvPalette.onBackground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: TvSpacing.xs),
                Text(
                  detail.description.trim().isEmpty
                      ? _labels.noDescription
                      : detail.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: TvPalette.onBackgroundMuted,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Inline player for the first part, sized to the 16:9 slot it replaces.
  Widget _buildPlayer(VideoDetailModel detail) {
    final TvPlaybackController? playback = _playback;
    if (playback == null) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: TvNetworkImage(detail.coverUrl),
        ),
      );
    }
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: TvVideoPlayer(
        controller: playback,
        posterUrl: detail.coverUrl,
        primaryFocusNode: _playerFocusNode,
        onToggleFullscreen: _enterFullscreen,
      ),
    );
  }

  Widget _buildMeta(IconData icon, String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: TvSpacing.sm),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(icon, size: 22, color: TvPalette.secondary),
        const SizedBox(width: TvSpacing.sm),
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 16,
            ),
          ),
        ),
        const SizedBox(width: TvSpacing.sm),
        Expanded(
          child: Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildRelated(
    List<VideoCardModel> related,
    double width,
    double railHeight,
  ) {
    if (related.isEmpty) {
      return _buildState(Icons.video_library_outlined, _labels.noRelated);
    }
    // TvGrid supplies the TvFocusable wrapper for each cell; the card below is
    // visual-only plus a tap callback, so activation is handled once. The cell
    // ratio is fixed so focus changes only scale the card in place.
    return TvGrid<VideoCardModel>(
      items: related,
      crossAxisCount: _relatedColumns,
      spacing: _relatedSpacing,
      childAspectRatio: _relatedCellRatio(width, railHeight),
      onExitLeft: () => _backFocusNode.requestFocus(),
      onItemActivate: (int index) => _openRelated(related[index]),
      itemBuilder: (BuildContext context, VideoCardModel video, int index) =>
          TvVideoCard(
            data: TvVideoCardData(
              title: video.title,
              subtitle: video.author.trim().isEmpty
                  ? t.video.unknownAuthor
                  : video.author,
              coverUrl: video.coverUrl,
              badge: video.badge.trim().isEmpty ? null : video.badge,
              durationSeconds: video.durationSeconds,
              viewCount: video.viewCount,
              danmakuCount: video.danmakuCount,
            ),
            onTap: () => _openRelated(video),
          ),
    );
  }

  void _openRelated(VideoCardModel video) {
    // The current page stays alive below the new route, so its audio has to be
    // stopped explicitly instead of relying on disposal.
    _playback?.pause();
    context.router.push(TvDetailRoute(bvid: video.id));
  }

  Widget _buildRetry() => TvFocusable(
    onActivate: () => ref.invalidate(detailProvider(widget.bvid)),
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: TvSpacing.lg,
        vertical: TvSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: TvPalette.primary),
      ),
      child: Text(
        t.common.retry,
        style: const TextStyle(
          color: TvPalette.onBackground,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );

  Widget _buildState(IconData icon, String message, {Widget? action}) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 56, color: TvPalette.onBackgroundMuted),
        const SizedBox(height: TvSpacing.md),
        Text(
          message,
          style: const TextStyle(
            color: TvPalette.onBackground,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (action != null) ...<Widget>[
          const SizedBox(height: TvSpacing.md),
          action,
        ],
      ],
    ),
  );
}

String _formatDuration(int totalSeconds) {
  final int hours = totalSeconds ~/ 3600;
  final int minutes = (totalSeconds % 3600) ~/ 60;
  final int seconds = totalSeconds % 60;
  String twoDigits(int value) => value.toString().padLeft(2, '0');
  return hours > 0
      ? '$hours:${twoDigits(minutes)}:${twoDigits(seconds)}'
      : '$minutes:${twoDigits(seconds)}';
}

class _DetailLabels {
  const _DetailLabels(this.zh);

  final bool zh;

  String get back => zh ? '返回' : 'Back';
  String get detail => zh ? '视频详情' : 'Video detail';
  String get author => zh ? 'UP主' : 'Uploader';
  String get views => zh ? '播放' : 'Views';
  String get danmaku => zh ? '弹幕' : 'Danmaku';
  String get likes => zh ? '点赞' : 'Likes';
  String get duration => zh ? '时长' : 'Duration';
  String get description => zh ? '简介' : 'Description';
  String get related => zh ? '相关推荐' : 'Related videos';
  String get noDescription => zh ? '暂无简介' : 'No description available';
  String get noRelated => zh ? '暂无相关推荐' : 'No related videos available';
  String get emptyDetail => zh ? '暂无视频详情' : 'No video details available';
}
