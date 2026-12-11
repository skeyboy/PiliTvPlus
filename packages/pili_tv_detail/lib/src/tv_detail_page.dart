library;

import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_comment/pili_tv_comment.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_player/pili_tv_player.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

import 'detail_routes.gr.dart';
import 'providers/detail_provider.dart';

/// The small surface the nested detail sections use to talk to their host.
///
/// Playback, in-page history and resume points live in the host state so a
/// section change never tears down the mpv session. Section pages only render
/// widgets and forward remote actions.
abstract class TvDetailHost {
  /// Steps back through the in-page play history.
  ///
  /// Returns false when there is nothing left to step back to, letting the
  /// back dispatcher fall through to a router pop.
  bool handleBack();

  /// Hands the remote focus back after entering/leaving fullscreen.
  void focusFullscreen();
  void focusPlayer();

  Widget buildOverview(BuildContext context);
  Widget buildEpisodes(BuildContext context);
  Widget buildRelated(BuildContext context);
  Widget buildFullscreen({required VoidCallback onToggleFullscreen});
}

/// Makes [TvDetailHost] visible to the nested `AutoRouter` pages.
class TvDetailHostScope extends InheritedWidget {
  const TvDetailHostScope({
    required this.host,
    required super.child,
    super.key,
  });

  final TvDetailHost host;

  static TvDetailHost of(BuildContext context) {
    final TvDetailHostScope? scope = context
        .dependOnInheritedWidgetOfExactType<TvDetailHostScope>();
    assert(scope != null, 'TvDetailHostScope is missing above this page');
    return scope!.host;
  }

  /// The host instance is stable, but every host rebuild produces fresh
  /// section widgets (a video switch changes [_bvid]), so dependents must be
  /// refreshed with it.
  @override
  bool updateShouldNotify(TvDetailHostScope oldWidget) => true;
}

/// Full-screen TV video detail page.
///
/// Layout is built for the remote, not for a pointer:
///
/// * The video owns the left column, enlarged 16:9, with a compact metadata
///   strip and a short description directly underneath it.
/// * The remaining left-column height is a vertically scrolling comment list.
/// * The right column is a full-height vertical related-video list. Picking one
///   pushes a new detail route, which is what "browse away from this video"
///   means on a TV. Same-uploader videos live on the episodes section instead.
@RoutePage()
class TvDetailPage extends ConsumerStatefulWidget {
  const TvDetailPage({super.key, @PathParam() required this.bvid});

  final String bvid;

  @override
  ConsumerState<TvDetailPage> createState() => _TvDetailPageState();
}

class _TvDetailPageState extends ConsumerState<TvDetailPage>
    with WidgetsBindingObserver
    implements TvDetailHost {
  /// Room TvGrid/TvFocusable keep inside their viewport for the focus rim.
  static const double _edgeInset = 14;

  /// Keep the related column readable without shrinking the preview.
  static const double _relatedPanelWidth = 460;
  static const double _relatedPanelRatio = 0.30;
  static const double _relatedColumnTextHeight = 82;
  static const double _bottomCardWidth = 300;
  static const double _relatedTileHeight =
      _bottomCardWidth * 9 / 16 + _relatedColumnTextHeight;
  static const int _bottomRowMax = 20;
  static const int _hostPanelMax = 12;
  static const double _metaStripHeight = 28;
  static const double _descriptionHeight = 20;

  /// Reserve the same compact strip in every comment state.
  static const double _minCommentsHeight = 96;

  final FocusNode _backFocusNode = FocusNode(debugLabel: 'TvDetail-back');

  /// Inline player controls; also the focus target restored after fullscreen.
  final FocusNode _playerFocusNode = FocusNode(debugLabel: 'TvDetail-player');

  /// Fullscreen player controls.
  final FocusNode _fullscreenFocusNode = FocusNode(
    debugLabel: 'TvDetail-fullscreen',
  );

  /// First comment card; ArrowLeft from the related column lands here (or on
  /// the player when there are no comments to focus).
  final FocusNode _commentsFocusNode = FocusNode(
    debugLabel: 'TvDetail-comments',
  );

  /// The video on screen. Starts at the route argument and changes when the
  /// user picks something from either list on this page.
  late String _bvid = widget.bvid;

  /// Videos played before [_bvid], newest last. Back pops this stack, which is
  /// what makes "return to the previous playback" work without leaving the
  /// page.
  final List<String> _history = <String>[];

  /// Resume points, so returning to an earlier video continues where it left
  /// off instead of restarting at frame zero.
  final Map<String, Duration> _resumeAt = <String, Duration>{};

  /// Last detail payload that resolved.
  ///
  /// Switching videos swaps the provider key, which briefly has no value; the
  /// page keeps rendering this model so the player is never torn down and
  /// restarted for a fetch.
  VideoDetailModel? _lastModel;

  /// Playback lives in the page state so toggling fullscreen re-parents the
  /// same texture instead of restarting from the first frame.
  TvPlaybackController? _playback;

  /// Last detail snapshot, kept so section pages can render loading/error
  /// states without watching the provider themselves.
  late AsyncValue<VideoDetailModel> _detail;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  /// Leaving the foreground stops playback.
  ///
  /// libmpv keeps decoding into its surface while the activity is paused, so a
  /// home-button press used to leave audio playing (and the decoder holding
  /// memory) behind the launcher. Resuming is deliberately manual: re-opening
  /// the app should not blast audio from a page the user left.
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
    _commentsFocusNode.dispose();
    _playback?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<VideoDetailModel> detail = ref.watch(
      detailProvider(_bvid),
    );
    _detail = detail;
    // Not a setState: the value is only read by this build and the next one,
    // and the provider itself is what triggers the rebuild.
    if (detail.value != null) _lastModel = detail.value;
    final VideoDetailModel? model = _lastModel;
    // The controller is created here, above the nested router, so moving
    // between overview / episodes / fullscreen cannot restart playback.
    if (model != null) _ensurePlayback(model);

    return TvDetailHostScope(host: this, child: const AutoRouter());
  }

  /// Back returns to the previous video before it leaves the detail route.
  @override
  bool handleBack() {
    if (_history.isEmpty) return false;
    final String previous = _history.removeLast();
    _switchTo(previous, recordHistory: false);
    return true;
  }

  /// Swaps the video in place, keeping a resume point for the one being left.
  void _switchTo(String bvid, {bool recordHistory = true}) {
    if (!mounted || bvid.isEmpty || bvid == _bvid) return;
    final TvPlaybackController? current = _playback;
    if (current != null) {
      if (current.isReady) _resumeAt[current.bvid] = current.position;
      current.pause();
    }
    setState(() {
      if (recordHistory) _history.add(_bvid);
      _bvid = bvid;
    });
  }

  /// Full-bleed playback used by the nested fullscreen section.
  ///
  /// The section owns its back scope and router pop; the host only supplies
  /// the same controller and poster so the texture is re-parented, not
  /// restarted.
  @override
  Widget buildFullscreen({required VoidCallback onToggleFullscreen}) {
    final VideoDetailModel? model = _lastModel;
    final TvPlaybackController? playback = _playback;
    if (model == null || playback == null) {
      return const Scaffold(backgroundColor: Color(0xFF000000));
    }
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: TvVideoPlayer(
        controller: playback,
        posterUrl: model.coverUrl,
        fullscreen: true,
        primaryFocusNode: _fullscreenFocusNode,
        onToggleFullscreen: onToggleFullscreen,
      ),
    );
  }

  @override
  void focusFullscreen() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _fullscreenFocusNode.requestFocus();
    });
  }

  @override
  void focusPlayer() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _playerFocusNode.requestFocus();
    });
  }

  /// Detail-specific labels are not in the shared slang catalog yet; keep
  /// them local and locale-aware instead of touching core translations.
  _DetailLabels get _labels =>
      _DetailLabels(LocaleSettings.currentLocale == AppLocale.zhCn);

  /// Overscan-safe page padding.
  ///
  /// TV panels crop a few percent off every edge, and a page that runs to the
  /// bezel reads as cramped from a sofa. Proportional insets keep the same
  /// optical margin on a 1080p panel and on a larger one.
  EdgeInsets _pageInsets(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return EdgeInsets.symmetric(
      horizontal: (size.width * 0.05).clamp(24.0, 72.0),
      vertical: (size.height * 0.05).clamp(16.0, 56.0),
    );
  }

  /// Overview section: header, then a split of player + comments (left) and a
  /// full-height related column (right).
  @override
  Widget buildOverview(BuildContext context) {
    final AsyncValue<VideoDetailModel> detail = _detail;
    final VideoDetailModel? model = _lastModel;
    final VoidCallback toggleFullscreen = () {
      // Use the section context: the fullscreen route belongs to the detail
      // page's own nested stack, not to the shell's content stack.
      context.router.push(TvDetailFullscreenRoute()).then((_) {
        focusFullscreen();
      });
    };
    return Scaffold(
      body: SafeArea(
        child: DecoratedBox(
          decoration: const BoxDecoration(color: TvPalette.background),
          child: Padding(
            padding: _pageInsets(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _buildHeader(detail, model),
                const SizedBox(height: TvSpacing.md - 2),
                Expanded(
                  child: _buildBody(
                    detail,
                    model,
                    onToggleFullscreen: toggleFullscreen,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Episodes section: the full same-uploader list behind the compact rail.
  @override
  Widget buildEpisodes(BuildContext context) {
    final VideoDetailModel? model = _lastModel;
    if (model == null) {
      return _buildSectionScaffold(
        context: context,
        title: _labels.episodes,
        child: _buildDetailState(_detail),
      );
    }
    final List<VideoCardModel> items = _hostItems(model);
    final String author = model.author.trim();
    return _buildSectionScaffold(
      context: context,
      title: author.isEmpty ? _labels.episodes : _labels.moreFromHost(author),
      child: items.isEmpty
          ? _buildState(Icons.video_library_outlined, _labels.noEpisodes)
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: _edgeInset),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  for (final VideoCardModel video in items)
                    _buildHostItem(video),
                ],
              ),
            ),
    );
  }

  /// Related section: the complete recommendation list in a focus grid-like
  /// wrap, reusing the same card builder as the overview rail.
  @override
  Widget buildRelated(BuildContext context) {
    final VideoDetailModel? model = _lastModel;
    if (model == null) {
      return _buildSectionScaffold(
        context: context,
        title: _labels.related,
        child: _buildDetailState(_detail),
      );
    }
    final List<VideoCardModel> items = _bottomItems(model);
    return _buildSectionScaffold(
      context: context,
      title: _labels.related,
      child: items.isEmpty
          ? _buildState(Icons.video_library_outlined, _labels.noRelated)
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: _edgeInset),
              child: Wrap(
                spacing: TvSpacing.md,
                runSpacing: TvSpacing.md,
                children: <Widget>[
                  for (final VideoCardModel video in items)
                    SizedBox(
                      width: _bottomCardWidth,
                      height: _relatedTileHeight,
                      child: _buildRelatedCard(video),
                    ),
                ],
              ),
            ),
    );
  }

  Widget _buildSectionScaffold({
    required BuildContext context,
    required String title,
    required Widget child,
  }) {
    return Scaffold(
      body: SafeArea(
        child: DecoratedBox(
          decoration: const BoxDecoration(color: TvPalette.background),
          child: Padding(
            padding: _pageInsets(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _buildChildHeader(context, title),
                const SizedBox(height: TvSpacing.md - 2),
                Expanded(child: child),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChildHeader(BuildContext context, String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        TvFocusable(
          autofocus: true,
          onActivate: () => context.router.maybePop(),
          child: _buildBackPill(),
        ),
        const SizedBox(width: TvSpacing.lg),
        Expanded(
          child: Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: TvPalette.onBackground,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackPill() => Container(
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
  );

  Widget _buildDetailState(AsyncValue<VideoDetailModel> detail) {
    return detail.when(
      skipLoadingOnRefresh: false,
      loading: () => _buildState(Icons.hourglass_top, t.common.loading),
      error: (Object error, StackTrace stackTrace) => _buildState(
        Icons.error_outline,
        t.common.error,
        action: _buildRetry(),
      ),
      data: (VideoDetailModel value) =>
          _buildState(Icons.video_library_outlined, _labels.emptyDetail),
    );
  }

  Widget _buildHeader(
    AsyncValue<VideoDetailModel> detail,
    VideoDetailModel? model,
  ) {
    final String? title = model?.title.trim();
    final TextStyle? titleStyle = Theme.of(context).textTheme.headlineMedium
        ?.copyWith(
          color: TvPalette.onBackground,
          fontWeight: FontWeight.w700,
          fontSize: 24,
        );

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
            // Leaves the page outright, discarding the in-page history: only
            // the remote's Back key walks that history. This section's nearest
            // router is the detail page's nested stack, so pop the *root*
            // stack to actually leave the full-screen detail route.
            onActivate: () => context.router.root.maybePop(),
            child: _buildBackPill(),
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
        if (_history.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: TvSpacing.md),
            child: _Pill(
              icon: Icons.history_rounded,
              label: _labels.backToPrevious,
            ),
          ),
      ],
    );
  }

  /// One row: left column owns player + info + comments, right column is a
  /// full-height related list. The old bottom rail is gone, so its height is
  /// now available to the player and the comment list.
  Widget _buildBody(
    AsyncValue<VideoDetailModel> detail,
    VideoDetailModel? model, {
    required VoidCallback onToggleFullscreen,
  }) {
    if (model == null) return _buildDetailState(detail);
    if (model.title.trim().isEmpty && model.coverUrl.trim().isEmpty) {
      return _buildState(Icons.video_library_outlined, _labels.emptyDetail);
    }

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // The related column may not eat the player on a narrow viewport.
        final double panelWidth = math.min(
          _relatedPanelWidth,
          constraints.maxWidth * _relatedPanelRatio,
        );
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: _buildStage(model, onToggleFullscreen: onToggleFullscreen),
            ),
            const SizedBox(width: TvSpacing.lg),
            SizedBox(
              width: panelWidth,
              child: _buildRelatedPanel(model, panelWidth),
            ),
          ],
        );
      },
    );
  }

  /// Player, compact info and the rest of the height for comments.
  ///
  /// The 16:9 player is capped by both the column width and a height budget
  /// that leaves room for the info block and a usable comment list, but never
  /// drops below [_playerMinHeightRatio] of the column height. It is centred
  /// so a wide viewport grows the picture instead of stretching it.
  Widget _buildStage(
    VideoDetailModel model, {
    required VoidCallback onToggleFullscreen,
  }) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool hasDescription = model.description.trim().isNotEmpty;
        final double infoHeight =
            _metaStripHeight +
            (hasDescription ? _descriptionHeight : 0) +
            TvSpacing.xs;
        // The panel owns loading / error / empty / data states. Reserving the
        // same compact strip for every state keeps the player's geometry stable
        // while comments load or fail.
        const double commentsReserve = _minCommentsHeight;
        // The preview is the hero: fill the left column's full width (16:9) and
        // only shrink when the vertical budget cannot fit the comment strip.
        // Width-first keeps the picture dominant on a wide 16:9 TV instead of
        // being pinched by a height ratio.
        final double fullWidthHeight = constraints.maxWidth * 9 / 16;
        final double heightCap =
            constraints.maxHeight - infoHeight - TvSpacing.sm - commentsReserve;
        final double playerHeight = math.max(
          0,
          math.min(fullWidthHeight, heightCap),
        );
        final double playerWidth = playerHeight * 16 / 9;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              width: playerWidth,
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: _buildPlayer(
                  model,
                  onToggleFullscreen: onToggleFullscreen,
                ),
              ),
            ),
            const SizedBox(height: TvSpacing.sm),
            SizedBox(height: _metaStripHeight, child: _buildMetaStrip(model)),
            if (hasDescription) ...<Widget>[
              const SizedBox(height: TvSpacing.xs),
              SizedBox(
                height: _descriptionHeight,
                child: Text(
                  model.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: TvPalette.onBackgroundMuted,
                    height: 1.4,
                  ),
                ),
              ),
            ],
            const SizedBox(height: TvSpacing.sm),
            SizedBox(
              height: commentsReserve,
              child: TvCommentPanel(
                aid: model.aid,
                focusNode: _commentsFocusNode,
                compact: true,
              ),
            ),
          ],
        );
      },
    );
  }

  /// Inline player for the current video.
  Widget _buildPlayer(
    VideoDetailModel model, {
    required VoidCallback onToggleFullscreen,
  }) {
    final TvPlaybackController? playback = _playback;
    if (playback == null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: TvNetworkImage(model.coverUrl),
      );
    }
    return TvVideoPlayer(
      controller: playback,
      posterUrl: model.coverUrl,
      primaryFocusNode: _playerFocusNode,
      onToggleFullscreen: onToggleFullscreen,
    );
  }

  Widget _buildMetaStrip(VideoDetailModel model) {
    final String author = model.author.trim().isEmpty
        ? t.video.unknownAuthor
        : model.author;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: <Widget>[
          _buildMetaItem(Icons.person_outline, author),
          _buildMetaItem(
            Icons.play_arrow_outlined,
            t.video.views(count: model.viewCount),
          ),
          _buildMetaItem(
            Icons.subtitles_outlined,
            t.video.danmaku(count: model.danmakuCount),
          ),
          _buildMetaItem(Icons.thumb_up_outlined, '${model.likeCount}'),
          _buildMetaItem(
            Icons.schedule_outlined,
            _formatDuration(model.durationSeconds),
          ),
        ],
      ),
    );
  }

  Widget _buildMetaItem(IconData icon, String value) => Padding(
    padding: const EdgeInsets.only(right: TvSpacing.lg),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 18, color: TvPalette.secondary),
        const SizedBox(width: TvSpacing.xs),
        Text(
          value,
          maxLines: 1,
          style: const TextStyle(
            color: TvPalette.onBackgroundMuted,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );

  /// Same-uploader item, used only by the episodes section (the overview's
  /// right column is reserved for related recommendations).
  Widget _buildHostItem(VideoCardModel video) {
    final bool current = video.id == _bvid;
    return Padding(
      padding: const EdgeInsets.only(bottom: TvSpacing.sm),
      child: TvFocusable(
        // Refreshes this page instead of pushing a route: the remote's Back
        // key then walks the play history inside the page.
        onActivate: () => _switchTo(video.id),
        child: Container(
          padding: const EdgeInsets.all(TvSpacing.sm),
          decoration: BoxDecoration(
            color: current ? TvPalette.surfaceRaised : TvPalette.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: current ? TvPalette.primary : TvPalette.outline,
            ),
          ),
          child: Row(
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 120,
                  height: 68,
                  child: TvNetworkImage(video.coverUrl),
                ),
              ),
              const SizedBox(width: TvSpacing.sm),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      video.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: TvPalette.onBackground,
                        fontSize: 14,
                        height: 1.3,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: TvSpacing.xs),
                    Text(
                      current ? _labels.nowPlaying : video.author.trim(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: current
                            ? TvPalette.primary
                            : TvPalette.onBackgroundMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Full-height vertical related column. Same data filter as the related
  /// section; ArrowLeft explicitly hands focus back to the left column so the
  /// remote never gets stranded at the right edge.
  Widget _buildRelatedPanel(VideoDetailModel model, double width) {
    final List<VideoCardModel> items = _bottomItems(
      model,
      limit: _bottomRowMax,
    );
    // Leave room for TvFocusable's rim on both sides.
    final double cardWidth = math.max(0.0, width - _edgeInset * 2);
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (FocusNode node, KeyEvent event) {
        if (event.logicalKey != LogicalKeyboardKey.arrowLeft) {
          return KeyEventResult.ignored;
        }
        if (event is KeyUpEvent || event is KeyRepeatEvent) {
          return KeyEventResult.handled;
        }
        final FocusNode target = _commentsFocusNode.context != null
            ? _commentsFocusNode
            : _playerFocusNode;
        target.requestFocus();
        return KeyEventResult.handled;
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          TvSectionHeader(title: _labels.related),
          Expanded(
            child: items.isEmpty
                ? _buildState(Icons.video_library_outlined, _labels.noRelated)
                : SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: _edgeInset),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        for (final VideoCardModel video in items)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: TvSpacing.sm,
                            ),
                            child: SizedBox(
                              width: cardWidth,
                              height:
                                  cardWidth * 9 / 16 + _relatedColumnTextHeight,
                              child: _buildRelatedCard(video),
                            ),
                          ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  /// Shared card builder for the related column and the related section.
  Widget _buildRelatedCard(VideoCardModel video) => TvFocusable(
    focusScale: 1.08,
    rimWidth: 2,
    glowRadius: 10,
    glowOpacity: 0.45,
    onActivate: () => _openRelated(video),
    child: TvVideoCard(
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

  /// Strictly same-uploader videos from the related payload.
  ///
  /// Never falls back to unrelated recommendations: the "UP episodes" rail
  /// and section must only claim videos whose author matches the detail model,
  /// otherwise the title lies about what the list contains. [limit] is omitted
  /// by the full episodes section; the compact rail passes [_hostPanelMax].
  List<VideoCardModel> _hostItems(VideoDetailModel model, {int? limit}) {
    final String author = model.author.trim();
    if (author.isEmpty) return const <VideoCardModel>[];
    Iterable<VideoCardModel> same = model.related.where(
      (VideoCardModel video) =>
          video.id != model.bvid && video.author.trim() == author,
    );
    if (limit != null) same = same.take(limit);
    return same.toList(growable: false);
  }

  /// Related videos minus whatever the right column is already showing, so
  /// the two lists never duplicate each other. [limit] is omitted by the full
  /// related section and set by the compact bottom rail.
  List<VideoCardModel> _bottomItems(VideoDetailModel model, {int? limit}) {
    final Set<String> inPanel = _hostItems(
      model,
      limit: _hostPanelMax,
    ).map((VideoCardModel video) => video.id).toSet();
    Iterable<VideoCardModel> items = model.related.where(
      (VideoCardModel video) =>
          video.id != model.bvid && !inPanel.contains(video.id),
    );
    if (limit != null) items = items.take(limit);
    final List<VideoCardModel> result = items.toList(growable: false);
    // A video whose related list holds only same-host entries still needs a
    // bottom rail; fall back to the full related list in that case.
    if (result.isNotEmpty) return result;
    Iterable<VideoCardModel> fallback = model.related.where(
      (VideoCardModel video) => video.id != model.bvid,
    );
    if (limit != null) fallback = fallback.take(limit);
    return fallback.toList(growable: false);
  }

  /// Creates (and starts) the playback session for [model], once per part.
  ///
  /// Called from the build of the data branch, so it stays guarded: it only
  /// allocates when the part actually changed, and it defers both `load()` and
  /// the previous controller's disposal to the next frame.
  void _ensurePlayback(VideoDetailModel model) {
    // The model still describes the previous video while the next detail
    // request is in flight; creating a session now would start it twice.
    if (model.bvid != _bvid) return;
    final TvPlaybackController? current = _playback;
    if (current != null &&
        current.bvid == model.bvid &&
        current.cid == model.cid) {
      return;
    }
    final TvPlaybackController next = TvPlaybackController(
      bvid: model.bvid,
      cid: model.cid,
      startAt: _resumeAt[model.bvid] ?? Duration.zero,
    );
    _playback = next;
    if (current != null) {
      if (current.isReady) _resumeAt[current.bvid] = current.position;
      WidgetsBinding.instance.addPostFrameCallback((_) => current.dispose());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || _playback != next) return;
      await next.load();
      // Offer Retry immediately on failure, without taking focus back from
      // someone who has already moved to comments or recommendations.
      if (mounted &&
          _playback == next &&
          next.status == TvPlaybackStatus.failed &&
          _backFocusNode.hasFocus) {
        _playerFocusNode.requestFocus();
      }
    });
  }

  void _openRelated(VideoCardModel video) {
    // The current page stays alive below the new route, so its audio has to be
    // stopped explicitly instead of relying on disposal.
    _playback?.pause();
    // Detail is a root route; pushing on this section's nested stack would
    // look for TvDetailRoute among the section pages and fail.
    context.router.root.push(TvDetailRoute(bvid: video.id));
  }

  Widget _buildRetry({VoidCallback? onRetry}) => TvFocusable(
    onActivate: onRetry ?? () => ref.invalidate(detailProvider(_bvid)),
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

  Widget _buildState(IconData icon, String message, {Widget? action}) =>
      // Section placeholders can be short on TV; shrink instead of overflowing.
      FittedBox(
        fit: BoxFit.scaleDown,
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

/// Small, non-focusable status pill (history hint in the header).
class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: TvSpacing.sm,
        vertical: TvSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: TvPalette.outline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 16, color: TvPalette.onBackgroundMuted),
          const SizedBox(width: TvSpacing.xs),
          Text(
            label,
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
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
  String get related => zh ? '相关推荐' : 'Related videos';
  String get episodes => zh ? 'UP 剧集' : 'Episodes';
  String get nowPlaying => zh ? '正在播放' : 'Now playing';
  String get backToPrevious => zh ? '按返回键回到上一个' : 'Back returns to previous';
  String get noRelated => zh ? '暂无相关推荐' : 'No related videos available';
  String get noEpisodes => zh ? '暂无同 UP 视频' : 'No videos from this uploader';
  String get emptyDetail => zh ? '暂无视频详情' : 'No video details available';

  String moreFromHost(String author) =>
      zh ? '$author · 更多视频' : 'More from $author';
}
