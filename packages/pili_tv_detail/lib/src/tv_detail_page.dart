library;

import 'dart:async';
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
import 'focus_navigation.dart';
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

  /// Right-hand panel content for one of the detail tabs.
  Widget buildDetailTab(BuildContext context, DetailTab tab);

  Widget buildEpisodes(BuildContext context);
  Widget buildFullscreen({required VoidCallback onToggleFullscreen});

  /// Toggles the fullscreen episode sheet.
  ///
  /// Bound to the player's "Episodes" control and to the remote's Menu key:
  /// one press shows the season, the next hides it.
  void toggleEpisodeSheet();

  /// Closes the sheet if it is open.
  ///
  /// Returns true when a sheet was actually dismissed, so the fullscreen
  /// section's Back handler can swallow that Back instead of popping the
  /// whole fullscreen route.
  bool closeEpisodeSheet();

  /// Toggles the fullscreen quality sheet (the "画质" control).
  void toggleQualitySheet();

  /// Closes the quality sheet if it is open. Returns true when dismissed.
  bool closeQualitySheet();
}

/// The three parallel panes on the right of the detail page.
///
/// [season] comes first so a video with a UP-owner collection lands on its
/// episode list; videos without one show an empty state there.
enum DetailTab { season, related, comments }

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
///   strip and a short description directly underneath it. No other content
///   competes with the picture on this side.
/// * The right column starts with a focus-selectable tab rail and switches
///   between comments and related videos through a nested `AutoTabsRouter`.
///   Picking a related video swaps this page's data in place; same-uploader
///   videos live on the episodes section.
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
  /// Narrower than before so the picture can run wider edge-to-edge.
  static const double _relatedPanelWidth = 380;
  static const double _relatedPanelRatio = 0.28;
  static const double _relatedColumnTextHeight = 82;
  static const int _hostPanelMax = 12;
  static const double _metaStripHeight = 28;
  static const double _descriptionHeight = 20;

  /// Inline player controls; also the focus target restored after fullscreen.
  final FocusNode _playerFocusNode = FocusNode(debugLabel: 'TvDetail-player');

  /// Fullscreen player controls.
  final FocusNode _fullscreenFocusNode = FocusNode(
    debugLabel: 'TvDetail-fullscreen',
  );

  /// First comment card; ArrowLeft from the right-hand tab panel lands here.
  final FocusNode _commentsFocusNode = FocusNode(
    debugLabel: 'TvDetail-comments',
  );

  /// First related card. ArrowRight off the rail lands here (per tab, so the
  /// rail always hands the remote to a *visible* card instead of an invisible
  /// placeholder node that could not be seen or left again).
  final FocusNode _relatedFocusNode = FocusNode(debugLabel: 'TvDetail-related');

  /// First episode chip in the related pane when a season is present. The tab
  /// rail's ArrowDown lands here so the remote enters the episode list first.
  final FocusNode _episodesFocusNode = FocusNode(
    debugLabel: 'TvDetail-episodes',
  );

  /// Keeps the two-pane tab rail focusable from either side.
  final TvChoiceRailController _tabRailController = TvChoiceRailController();

  /// Right-pane scrolls; reset to the top when the video changes so a new
  /// season never inherits the previous video's scrolled position.
  final ScrollController _relatedScroll = ScrollController();
  final ScrollController _seasonScroll = ScrollController();

  /// bvid for which the initial right-pane tab has been resolved.
  ///
  /// The route declares 剧集 as the initial tab to serve videos with a UP
  /// collection. Videos without one would otherwise open on an empty 剧集
  /// pane; we redirect those to 相关推荐 once per video (below), then stop so
  /// a user who deliberately switches back to 剧集 is never bounced again.
  String? _initialTabResolvedFor;

  /// Fullscreen episode sheet state. The player's "Episodes" control / Menu
  /// key asks the host to set [_showEpisodeSheet]; the sheet is a focusable
  /// overlay that consumes Back before the fullscreen route can pop.
  bool _showEpisodeSheet = false;
  final FocusNode _sheetEntryNode = FocusNode(debugLabel: 'TvDetail-sheet');

  /// Top row of the sheet when the playing part is not row 0. The modal has
  /// nothing focusable above it, so Up from this node is swallowed instead of
  /// leaking the remote onto the player behind the overlay.
  final FocusNode _sheetTopNode = FocusNode(debugLabel: 'TvDetail-sheet-top');

  /// Rebuilt per open with an `initialScrollOffset` pointing at the playing
  /// episode. A season can be 600+ parts, so the row that should take focus is
  /// usually *outside* the built window — jumping after the fact would race
  /// the focus request against a list that has not laid out yet.
  ScrollController? _sheetScroll;

  /// Fixed row pitch of the sheet list, used to compute that offset.
  static const double _sheetItemExtent = 46;

  /// Fullscreen quality sheet state. Only one fullscreen sheet is open at a
  /// time: opening the quality list closes the season list and vice versa.
  bool _showQualitySheet = false;
  final FocusNode _qualitySheetNode = FocusNode(
    debugLabel: 'TvDetail-quality-sheet',
  );

  /// Current quality-tier index when the sheet opens; the selected row takes
  /// focus so confirming with OK on the first press keeps the current tier.
  int _qualitySheetIndex = 0;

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

  /// The detail video [_playback] was created for. A season episode switch
  /// reuses the same controller and only swaps its stream, so this stays at
  /// the detail bvid while [_playingBvid] advances. [_ensurePlayback] keys on
  /// this field: rebuilding for any other reason must not reset an in-place
  /// episode switch back to the season's first video.
  String? _playbackDetailBvid;

  /// The part actually loaded in the player. Equal to [_bvid] until the user
  /// picks another episode of the season (or auto-play advances).
  String _playingBvid = '';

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
    _playerFocusNode.dispose();
    _fullscreenFocusNode.dispose();
    _commentsFocusNode.dispose();
    _relatedFocusNode.dispose();
    _episodesFocusNode.dispose();
    _relatedScroll.dispose();
    _seasonScroll.dispose();
    _sheetEntryNode.dispose();
    _sheetTopNode.dispose();
    _qualitySheetNode.dispose();
    _sheetScroll?.dispose();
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
  ///
  /// [saveResume] is false when the current video just finished: its position
  /// sits at the very end, and saving that would make a later visit resume at
  /// the last frame (and immediately re-trigger completion).
  void _switchTo(
    String bvid, {
    bool recordHistory = true,
    bool saveResume = true,
  }) {
    if (!mounted || bvid.isEmpty || bvid == _bvid) return;
    final TvPlaybackController? current = _playback;
    if (current != null) {
      if (saveResume && current.isReady) {
        _resumeAt[current.bvid] = current.position;
      }
      current.pause();
    }
    setState(() {
      if (recordHistory) _history.add(_bvid);
      _bvid = bvid;
      // The old season's episode list means nothing for the new video; drop
      // the fullscreen sheet instead of leaving it bound to stale parts.
      _showEpisodeSheet = false;
    });
    // The pane is rebuilt with the new model; start its episode list at the
    // top. Post-frame because the scroll view may be detached during build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_relatedScroll.hasClients) _relatedScroll.jumpTo(0);
      if (_seasonScroll.hasClients) _seasonScroll.jumpTo(0);
    });
  }

  /// One-click episode switch: replace the stream behind the *existing*
  /// player, without changing the detail route, re-fetching the detail, or
  /// re-parenting/rebuilding the video texture.
  ///
  /// This is deliberately not [_switchTo]: the season stays mounted and only
  /// [_playingBvid] moves, so the episode strip keeps its state and the remote
  /// never sees a blank frame from a fresh mpv session.
  void _switchEpisode(
    VideoSeasonEpisode episode, {
    bool fromCompletion = false,
  }) {
    final TvPlaybackController? playback = _playback;
    final String bvid = episode.bvid.trim();
    if (!mounted || playback == null || bvid.isEmpty) return;
    if (episode.cid <= 0) return;
    // The same part is already loaded and the user just tapped it again.
    if (!fromCompletion && bvid == _playingBvid) return;
    // Leaving a part that has not finished keeps its resume point; a finished
    // one sits at the very end and must restart from zero when revisited.
    if (!fromCompletion && playback.isReady) {
      _resumeAt[playback.bvid] = playback.position;
    }
    if (fromCompletion) _resumeAt.remove(bvid);
    final Duration startAt = _resumeAt[bvid] ?? Duration.zero;
    setState(() => _playingBvid = bvid);
    unawaited(
      playback.switchSource(bvid: bvid, cid: episode.cid, startAt: startAt),
    );
    unawaited(_loadDanmaku(playback, episode.cid));
  }

  /// Auto-advance one episode of the current season.
  ///
  /// Called by the player at end-of-stream. Guarded twice: a stale callback
  /// from a controller that was already replaced/paused must not switch, and a
  /// video that is not part of a season (or is its last episode) just stops.
  void _handleCompleted(
    TvPlaybackController controller,
    VideoDetailModel model,
  ) {
    if (!mounted) return;
    if (!identical(_playback, controller)) return;
    if (model.bvid != _bvid) return;
    final String? nextBvid = nextEpisodeBvid(model.episodes, _playingBvid);
    if (nextBvid == null || nextBvid == _playingBvid) return;
    final VideoSeasonEpisode next = model.episodes.firstWhere(
      (VideoSeasonEpisode episode) => episode.bvid == nextBvid,
      orElse: () => VideoSeasonEpisode(bvid: nextBvid),
    );
    _switchEpisode(next, fromCompletion: true);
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
    // A single-part video has nothing to pick from: hiding the control beats
    // opening an empty sheet from the menu key.
    final bool hasSeason = model.episodes.length > 1;
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: Stack(
        children: <Widget>[
          Positioned.fill(
            child: TvVideoPlayer(
              controller: playback,
              posterUrl: _playingCover(model),
              title: _playingTitle(model),
              fullscreen: true,
              // The inline page keeps its own node; this page has to claim the
              // remote as soon as it mounts, otherwise no node is focused and
              // every key (including ArrowDown onto the control bar) goes
              // nowhere.
              autofocus: true,
              primaryFocusNode: _fullscreenFocusNode,
              onToggleFullscreen: onToggleFullscreen,
              onToggleEpisodes: hasSeason ? toggleEpisodeSheet : null,
              onToggleQuality: toggleQualitySheet,
              overlayOpen: _showEpisodeSheet || _showQualitySheet,
            ),
          ),
          if (_showEpisodeSheet && hasSeason)
            Positioned.fill(child: _buildEpisodeSheet(model)),
          if (_showQualitySheet) Positioned.fill(child: _buildQualitySheet()),
        ],
      ),
    );
  }

  /// Fullscreen episode sheet: a right-hand overlay that keeps the picture
  /// visible on the left while the remote browses the season. Picking a row
  /// switches the stream in place and dismisses the sheet, so playback
  /// continues without a route change.
  Widget _buildEpisodeSheet(VideoDetailModel model) {
    final List<VideoSeasonEpisode> episodes = model.episodes;
    final int playingIndex = _sheetPlayingIndex(model);
    final Size size = MediaQuery.sizeOf(context);
    final double width = math.min(560, size.width * 0.46);
    return Stack(
      children: <Widget>[
        // Dim the picture so the sheet reads as a layer above it. Not
        // focusable and not tappable: TV remotes have no pointer, and Back is
        // the documented way out.
        Positioned.fill(
          child: IgnorePointer(
            child: ColoredBox(color: Colors.black.withValues(alpha: 0.45)),
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          bottom: 0,
          width: width,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: TvPalette.background.withValues(alpha: 0.98),
              border: const Border(left: BorderSide(color: TvPalette.outline)),
            ),
            // Left is the "back out of this layer" gesture here — without it
            // the remote would walk off the sheet onto the player surface and
            // leave a dead modal layer on screen. Back itself is handled
            // earlier by the fullscreen TvBackScope. The Menu key repeats its
            // action in here too: while a row owns the remote the player
            // surface never sees the key, so without this the sheet could only
            // be closed with Back.
            child: Focus(
              canRequestFocus: false,
              skipTraversal: true,
              onKeyEvent: (FocusNode node, KeyEvent event) {
                if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
                  return KeyEventResult.ignored;
                }
                if (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
                    event.logicalKey == LogicalKeyboardKey.contextMenu) {
                  closeEpisodeSheet();
                  return KeyEventResult.handled;
                }
                // Single-column modal: swallow Right at every row and Up at
                // the top row. Otherwise Flutter's traversal walks off the
                // sheet onto the video, leaving an overlay with no remote.
                if (escapesSheet(
                  key: event.logicalKey,
                  primary: FocusManager.instance.primaryFocus,
                  topRow: playingIndex == 0 ? _sheetEntryNode : _sheetTopNode,
                )) {
                  return KeyEventResult.handled;
                }
                return KeyEventResult.ignored;
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: TvSpacing.md,
                  vertical: TvSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(child: _buildSeasonHeading(model)),
                        const SizedBox(width: TvSpacing.sm),
                        Text(
                          _labels.sheetHint,
                          maxLines: 1,
                          style: const TextStyle(
                            color: TvPalette.onBackgroundMuted,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: TvSpacing.sm),
                    Expanded(
                      child: ListView.builder(
                        controller: _sheetScroll,
                        itemExtent: _sheetItemExtent,
                        padding: EdgeInsets.zero,
                        itemCount: episodes.length,
                        itemBuilder: (BuildContext context, int index) {
                          final VideoSeasonEpisode episode = episodes[index];
                          final bool current =
                              episode.bvid ==
                              (_playingBvid.isEmpty
                                  ? model.bvid
                                  : _playingBvid);
                          return TvFocusable(
                            focusNode: current
                                ? _sheetEntryNode
                                : index == 0
                                ? _sheetTopNode
                                : null,
                            focusScale: 1.0,
                            rimWidth: 1,
                            rimRadius: 10,
                            glowRadius: 0,
                            glowOpacity: 0,
                            onActivate: () => _activateFromSheet(episode),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                bottom: TvSpacing.xs,
                              ),
                              child: _buildEpisodeRow(
                                episode,
                                current: current,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Fullscreen quality sheet: a compact right-hand overlay listing the
  /// progressive tiers the player can actually deliver. The current tier is
  /// highlighted and takes focus; confirming another tier switches the stream
  /// in place at the same position and dismisses the sheet.
  Widget _buildQualitySheet() {
    final TvPlaybackController? playback = _playback;
    final List<int> tiers = TvPlaybackController.playbackQualities;
    final int current = playback?.quality ?? 0;
    final int selected = _qualitySheetIndex.clamp(0, tiers.length - 1);
    final Size size = MediaQuery.sizeOf(context);
    final double width = math.min(360, size.width * 0.34);
    return Stack(
      children: <Widget>[
        Positioned.fill(
          child: IgnorePointer(
            child: ColoredBox(color: Colors.black.withValues(alpha: 0.45)),
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          bottom: 0,
          width: width,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: TvPalette.background.withValues(alpha: 0.98),
              border: const Border(left: BorderSide(color: TvPalette.outline)),
            ),
            // Single-column modal: Left / Menu close, Right has nowhere to go
            // and Up from the first row must not leak onto the video behind.
            child: Focus(
              canRequestFocus: false,
              skipTraversal: true,
              onKeyEvent: (FocusNode node, KeyEvent event) {
                if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
                  return KeyEventResult.ignored;
                }
                if (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
                    event.logicalKey == LogicalKeyboardKey.contextMenu) {
                  closeQualitySheet();
                  return KeyEventResult.handled;
                }
                if (escapesSheet(
                  key: event.logicalKey,
                  primary: FocusManager.instance.primaryFocus,
                  topRow: _qualitySheetNode,
                )) {
                  return KeyEventResult.handled;
                }
                return KeyEventResult.ignored;
              },
              child: Padding(
                padding: EdgeInsets.all(TvSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(
                      _labels.quality,
                      style: const TextStyle(
                        color: TvPalette.onBackground,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: TvSpacing.xs),
                    Text(
                      _labels.qualityHint,
                      maxLines: 2,
                      style: const TextStyle(
                        color: TvPalette.onBackgroundMuted,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: TvSpacing.sm),
                    Expanded(
                      child: ListView.builder(
                        itemCount: tiers.length,
                        itemExtent: _sheetItemExtent,
                        padding: EdgeInsets.zero,
                        itemBuilder: (BuildContext context, int index) {
                          final int tier = tiers[index];
                          final bool isCurrent = tier == current;
                          final bool isSelected = index == selected;
                          return TvFocusable(
                            focusNode: isSelected ? _qualitySheetNode : null,
                            focusScale: 1.0,
                            rimWidth: 1,
                            rimRadius: 10,
                            glowRadius: 0,
                            glowOpacity: 0,
                            onActivate: () => _selectQuality(tier),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                bottom: TvSpacing.xs,
                              ),
                              child: Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Text(
                                      formatPlaybackQuality(tier),
                                      style: TextStyle(
                                        color: isCurrent
                                            ? TvPalette.primary
                                            : TvPalette.onBackground,
                                        fontSize: 17,
                                        fontWeight: isCurrent
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  if (isCurrent)
                                    Icon(
                                      Icons.check_rounded,
                                      size: 18,
                                      color: TvPalette.primary,
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Switches the stream to [quality] in place and closes the sheet.
  void _selectQuality(int quality) {
    _playback?.switchQuality(quality);
    closeQualitySheet();
  }

  /// Switches to [episode] from the fullscreen sheet and closes it.
  void _activateFromSheet(VideoSeasonEpisode episode) {
    _switchEpisode(episode);
    closeEpisodeSheet();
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

  @override
  void toggleEpisodeSheet() {
    if (_showEpisodeSheet) {
      closeEpisodeSheet();
      return;
    }
    final VideoDetailModel? model = _lastModel;
    if (!mounted || model == null || model.episodes.isEmpty) return;
    // Open where the user already is: two rows of context above the playing
    // part so the sheet does not read as "the season starts here".
    final int index = _sheetPlayingIndex(model);
    _sheetScroll?.dispose();
    _sheetScroll = ScrollController(
      initialScrollOffset: index <= 2 ? 0 : (index - 2) * _sheetItemExtent,
    );
    setState(() => _showEpisodeSheet = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Focus lands on the playing episode so a 600-part season opens where
      // the user already is, not at part one.
      if (mounted) _sheetEntryNode.requestFocus();
    });
  }

  @override
  bool closeEpisodeSheet() {
    if (!_showEpisodeSheet) return false;
    setState(() => _showEpisodeSheet = false);
    _sheetScroll?.dispose();
    _sheetScroll = null;
    // Back out of the sheet returns the remote to the picture, never to a
    // control bar the user did not ask for.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _fullscreenFocusNode.requestFocus();
    });
    return true;
  }

  @override
  void toggleQualitySheet() {
    if (_showQualitySheet) {
      closeQualitySheet();
      return;
    }
    if (!mounted || _playback == null) return;
    // Mutually exclusive with the season sheet: only one modal owns the remote.
    if (_showEpisodeSheet) closeEpisodeSheet();
    final List<int> tiers = TvPlaybackController.playbackQualities;
    final int index = tiers.indexOf(_playback!.quality);
    _qualitySheetIndex = index < 0 ? 0 : index;
    setState(() => _showQualitySheet = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _qualitySheetNode.requestFocus();
    });
  }

  @override
  bool closeQualitySheet() {
    if (!_showQualitySheet) return false;
    setState(() => _showQualitySheet = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _fullscreenFocusNode.requestFocus();
    });
    return true;
  }

  /// Index of the part the player is on, or 0 when the season has no matching
  /// entry (the sheet then just starts at the top).
  int _sheetPlayingIndex(VideoDetailModel model) {
    final String target = _playingBvid.isEmpty ? model.bvid : _playingBvid;
    for (int index = 0; index < model.episodes.length; index++) {
      if (model.episodes[index].bvid == target) return index;
    }
    return 0;
  }

  /// Detail-specific labels are not in the shared slang catalog yet; keep
  /// them local and locale-aware instead of touching core translations.
  _DetailLabels get _labels =>
      _DetailLabels(LocaleSettings.currentLocale == AppLocale.zhCn);

  /// The episode currently loaded in the player, if it differs from the
  /// detail video. Used so the control bar shows the title/cover of what is
  /// actually on screen after a one-click season switch.
  VideoSeasonEpisode? _playingEpisode(VideoDetailModel model) {
    if (_playingBvid.isEmpty || _playingBvid == model.bvid) return null;
    for (final VideoSeasonEpisode episode in model.episodes) {
      if (episode.bvid == _playingBvid) return episode;
    }
    return null;
  }

  String _playingTitle(VideoDetailModel model) {
    final VideoSeasonEpisode? episode = _playingEpisode(model);
    if (episode != null && episode.title.trim().isNotEmpty) {
      return episode.title;
    }
    return model.title;
  }

  String _playingCover(VideoDetailModel model) {
    final VideoSeasonEpisode? episode = _playingEpisode(model);
    if (episode != null && episode.coverUrl.trim().isNotEmpty) {
      return episode.coverUrl;
    }
    return model.coverUrl;
  }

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

  /// Overview section: an edge-to-edge split of player + info (left) and a
  /// full-height tab panel (right). There is no title row — the picture starts
  /// at the top bezel and the video title lives in the player's control bar.
  @override
  Widget buildOverview(BuildContext context) {
    final AsyncValue<VideoDetailModel> detail = _detail;
    final VideoDetailModel? model = _lastModel;
    final VoidCallback toggleFullscreen = () {
      // Use the section context: the fullscreen route belongs to the detail
      // page's own nested stack, not to the shell's content stack.
      // The pushed page autofocuses its own surface; the extra request covers
      // the frame where the route is still being mounted. (This used to hang
      // off `push(...).then`, which fires on *pop* — so the fullscreen page
      // never had a focused surface and its control bar could not be reached.)
      context.router.push(TvDetailFullscreenRoute());
      focusFullscreen();
    };
    // Back has no header pill any more: the remote's Back key is handled by
    // the section's TvBackScope, and the control bar offers a text "Back".
    final VoidCallback exit = () => context.router.root.maybePop();
    final Size size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(color: TvPalette.background),
        // A small margin on all four sides (overscan-safe), then the preview
        // and the recommendation column split whatever is left.
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: (size.width * 0.025).clamp(16.0, 40.0),
            vertical: (size.height * 0.02).clamp(12.0, 28.0),
          ),
          child: _buildBody(
            detail,
            model,
            onToggleFullscreen: toggleFullscreen,
            onExit: exit,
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

  /// Right-hand tab content, rendered inside the nested tab router.
  ///
  /// The tab pages themselves stay thin: all payloads come from the host so a
  /// video switch never has to rebuild the whole detail page.
  @override
  Widget buildDetailTab(BuildContext context, DetailTab tab) {
    final VideoDetailModel? model = _lastModel;
    if (model == null) return _buildDetailState(_detail);
    switch (tab) {
      case DetailTab.season:
        return _buildSeasonTab(model);
      case DetailTab.comments:
        return TvCommentPanel(aid: model.aid, focusNode: _commentsFocusNode);
      case DetailTab.related:
        return _buildRelatedTab(model);
    }
  }

  /// The "剧集" tab: the flat episode list of the UP-owner collection.
  ///
  /// Empty when the video is not part of a season. Owns [_episodesFocusNode]
  /// so ArrowDown off the rail lands on the first episode.
  Widget _buildSeasonTab(VideoDetailModel model) {
    final List<VideoSeasonEpisode> episodes = model.episodes;
    if (episodes.isEmpty) {
      return _buildState(Icons.video_library_outlined, _labels.noSeason);
    }
    return SingleChildScrollView(
      controller: _seasonScroll,
      padding: const EdgeInsets.symmetric(horizontal: _edgeInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _buildSeasonHeading(model),
          const SizedBox(height: TvSpacing.xs),
          for (int index = 0; index < episodes.length; index++)
            Padding(
              padding: const EdgeInsets.only(bottom: TvSpacing.xs),
              child: _buildEpisodeItem(
                episodes[index],
                focusNode: index == 0 ? _episodesFocusNode : null,
                current: episodes[index].bvid == _playingBvid,
              ),
            ),
        ],
      ),
    );
  }

  /// The "相关推荐" tab: unrelated recommendations only — episodes now live in
  /// their own tab. The first card owns the entry focus.
  Widget _buildRelatedTab(VideoDetailModel model) {
    final List<VideoCardModel> items = _bottomItems(model);
    if (items.isEmpty) {
      return _buildState(Icons.video_library_outlined, _labels.noRelated);
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double cardWidth = math.max(
          0.0,
          constraints.maxWidth - 2 * _edgeInset,
        );
        return SingleChildScrollView(
          controller: _relatedScroll,
          padding: const EdgeInsets.symmetric(horizontal: _edgeInset),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              for (int index = 0; index < items.length; index++)
                Padding(
                  padding: const EdgeInsets.only(bottom: TvSpacing.sm),
                  child: SizedBox(
                    width: cardWidth,
                    height: cardWidth * 9 / 16 + _relatedColumnTextHeight,
                    child: _buildRelatedCard(
                      items[index],
                      focusNode: index == 0 ? _relatedFocusNode : null,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSeasonHeading(VideoDetailModel model) {
    final String title = model.seasonTitle.trim();
    return Text(
      title.isEmpty
          ? _labels.episodes
          : _labels.seasonEpisodes(title, model.episodes.length),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: TvPalette.primary,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  /// One compact episode row: number + title + duration, with the currently
  /// playing episode highlighted so the remote can see where it is in the
  /// season. Activating switches to that video in place (连播 continues from
  /// there).
  Widget _buildEpisodeItem(
    VideoSeasonEpisode episode, {
    FocusNode? focusNode,
    required bool current,
  }) {
    return TvFocusable(
      focusNode: focusNode,
      focusScale: 1.0,
      rimWidth: 1,
      rimRadius: 10,
      glowRadius: 0,
      glowOpacity: 0,
      // One-click switch: swap the stream behind the existing player rather
      // than changing the detail route / rebuilding the mpv session.
      onActivate: () => _switchEpisode(episode),
      child: _buildEpisodeRow(episode, current: current),
    );
  }

  /// The visual of one episode row, shared by the tab list and the fullscreen
  /// sheet. Focus, gestures and activation belong to the callers, which differ
  /// (the sheet has to dismiss itself after a pick).
  Widget _buildEpisodeRow(VideoSeasonEpisode episode, {required bool current}) {
    final String number = episode.index > 0 ? '${episode.index}' : '·';
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: TvSpacing.sm,
        vertical: TvSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: current ? TvPalette.surfaceRaised : TvPalette.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: current ? TvPalette.primary : TvPalette.outline,
        ),
      ),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 34,
            child: Text(
              number,
              style: TextStyle(
                color: current
                    ? TvPalette.primary
                    : TvPalette.onBackgroundMuted,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Expanded(
            child: Text(
              episode.title.trim().isEmpty
                  ? _labels.episode(number)
                  : episode.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: TvPalette.onBackground,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (current) ...<Widget>[
            const SizedBox(width: TvSpacing.xs),
            Text(
              _labels.nowPlaying,
              style: const TextStyle(
                color: TvPalette.primary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ] else if (episode.durationSeconds > 0)
            Text(
              _formatDuration(episode.durationSeconds),
              style: const TextStyle(
                color: TvPalette.onBackgroundMuted,
                fontSize: 12,
              ),
            ),
        ],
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

  /// One row: the left column owns the player and its information, the right
  /// column owns the auto_route tab panel.
  Widget _buildBody(
    AsyncValue<VideoDetailModel> detail,
    VideoDetailModel? model, {
    required VoidCallback onToggleFullscreen,
    required VoidCallback onExit,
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
              child: _buildStage(
                model,
                onToggleFullscreen: onToggleFullscreen,
                onExit: onExit,
              ),
            ),
            const SizedBox(width: TvSpacing.lg),
            SizedBox(width: panelWidth, child: _buildDetailTabs(model)),
          ],
        );
      },
    );
  }

  /// Player and video information fill the whole left column.
  ///
  /// The player takes every pixel left above the compact info strip and
  /// letterboxes the 16:9 picture inside itself (black fill), so the preview
  /// area is fully used no matter the panel's aspect ratio.
  Widget _buildStage(
    VideoDetailModel model, {
    required VoidCallback onToggleFullscreen,
    required VoidCallback onExit,
  }) {
    final bool hasDescription = model.description.trim().isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: _buildPlayer(
            model,
            onToggleFullscreen: onToggleFullscreen,
            onExit: onExit,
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
      ],
    );
  }

  /// Entry focus node for a tab by its index in the three-tab rail:
  /// 0 = 剧集 (episodes), 1 = 相关推荐, 2 = 评论.
  FocusNode _tabEntryNode(int index) => switch (index) {
    0 => _episodesFocusNode,
    1 => _relatedFocusNode,
    _ => _commentsFocusNode,
  };

  /// Right-hand pane: a focus-selectable rail driving a nested auto_route
  /// tab router. Both panes are real child routes of the overview section, so
  /// focus and loading states survive repeated tab switches.
  Widget _buildDetailTabs(VideoDetailModel model) {
    final Translations t = Translations.of(context);
    return AutoTabsRouter(
      routes: const <PageRouteInfo>[
        TvDetailSeasonRoute(),
        TvDetailRelatedRoute(),
        TvDetailCommentsRoute(),
      ],
      builder: (BuildContext context, Widget child) {
        final TabsRouter tabs = AutoTabsRouter.of(context);
        // A video without a season has nothing in the initial 剧集 tab. Point
        // it at 相关推荐 once so the remote lands on real content, then leave
        // the user's own tab choice alone for the rest of this video.
        // Key on the model's bvid, not the route's: after a switch the new
        // provider is still loading and _lastModel describes the old video.
        if (_initialTabResolvedFor != model.bvid) {
          _initialTabResolvedFor = model.bvid;
          final int initial = initialDetailTabIndex(
            hasSeason: model.episodes.isNotEmpty,
          );
          if (initial != 0 && tabs.activeIndex == 0) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) tabs.setActiveIndex(initial);
            });
          }
        }
        // The boundary has to wrap the rail *and* the panel: ArrowLeft off the
        // rail asks `TvPaneBoundary.maybeOf` for the pane on its left, and when
        // the rail sat outside the boundary that lookup found nothing — focus
        // stayed on the tab and the preview (and the fullscreen button inside
        // it) became unreachable.
        return TvPaneBoundary(
          onExitLeft: () {
            _playerFocusNode.requestFocus();
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TvChoiceRail(
                labels: <String>[
                  // Kept short on purpose: three labels have to fit the narrow
                  // right-hand pane without pushing one off the rail.
                  _labels.seasonTab,
                  _labels.related,
                  t.comments.title,
                ],
                selectedIndex: tabs.activeIndex,
                onChanged: (int index) => tabs.setActiveIndex(index),
                controller: _tabRailController,
                // ArrowDown / ArrowRight enter the visible tab's real first
                // row: episodes, a related card, or the first comment.
                downFocusNode: _tabEntryNode(tabs.activeIndex),
                trailingFocusNode: _tabEntryNode(tabs.activeIndex),
              ),
              const SizedBox(height: TvSpacing.xs),
              Expanded(
                // Not focusable: it only watches for the two pane-boundary
                // keys. A focusable wrapper here used to swallow the remote
                // into an invisible node.
                child: Focus(
                  canRequestFocus: false,
                  onKeyEvent: (_, KeyEvent event) {
                    if (event is! KeyDownEvent) return KeyEventResult.ignored;
                    final LogicalKeyboardKey key = event.logicalKey;
                    if (key == LogicalKeyboardKey.arrowLeft) {
                      _playerFocusNode.requestFocus();
                      return KeyEventResult.handled;
                    }
                    // Up from the *first* row of the active tab goes back to
                    // the rail by node. Geometric traversal across the nested
                    // tab router is not stable; deeper rows keep their normal
                    // in-list movement and are deliberately left untouched.
                    if (exitsTabPaneUp(
                      key: key,
                      primary: FocusManager.instance.primaryFocus,
                      firstRow: _tabEntryNode(tabs.activeIndex),
                    )) {
                      _tabRailController.focusSelected();
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: child,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Inline player for the current video.
  Widget _buildPlayer(
    VideoDetailModel model, {
    required VoidCallback onToggleFullscreen,
    required VoidCallback onExit,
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
      posterUrl: _playingCover(model),
      title: _playingTitle(model),
      autofocus: true,
      primaryFocusNode: _playerFocusNode,
      onToggleFullscreen: onToggleFullscreen,
      onExit: onExit,
      onNavigateRight: () => _tabRailController.focusSelected(),
      onNavigateDown: () => _tabRailController.focusSelected(),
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

  /// Shared card builder for the related tab and the episodes section.
  Widget _buildRelatedCard(VideoCardModel video, {FocusNode? focusNode}) =>
      TvFocusable(
        // Quiet focus: no scale-up and no glow on the recommendation cards so
        // the panel stays calm. A single 1px rim still shows where the remote
        // is.
        focusNode: focusNode,
        focusScale: 1.0,
        rimWidth: 1,
        rimRadius: 12,
        glowRadius: 0,
        glowOpacity: 0,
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
    // Key on the detail identity, not `current.bvid`: an in-place season
    // switch mutates the controller's bvid/cid while the detail stays put, and
    // that must survive this rebuild.
    if (current != null && _playbackDetailBvid == model.bvid) return;
    // Declared first, then assigned: the completion closure captures it, and
    // a variable cannot be referenced inside its own initializer in Dart.
    late final TvPlaybackController next;
    next = TvPlaybackController(
      bvid: model.bvid,
      cid: model.cid,
      resolveStream: _resolveStream,
      startAt: _resumeAt[model.bvid] ?? Duration.zero,
      // Captures the part it belongs to, so a stale controller cannot advance
      // a season after it has been replaced by a newer playback session.
      onCompleted: () => _handleCompleted(next, model),
    );
    _playback = next;
    _playbackDetailBvid = model.bvid;
    _playingBvid = model.bvid;
    unawaited(_loadDanmaku(next, model.cid));
    if (current != null) {
      if (current.isReady) _resumeAt[current.bvid] = current.position;
      WidgetsBinding.instance.addPostFrameCallback((_) => current.dispose());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || _playback != next) return;
      await next.load();
      // On failure the surface is already the focus target (the overview
      // autofocuses the player), so the retry pill lights up on its own — no
      // need to steal focus back from the right-hand panel.
    });
  }

  /// Loads and injects the XML danmaku for one part.
  ///
  /// Kept outside the player so the player package stays free of the data
  /// layer; it only receives already-decoded, paint-ready messages. A stale
  /// response (the viewer switched parts again) is dropped rather than
  /// painting comments over the wrong video.
  Future<void> _loadDanmaku(TvPlaybackController controller, int cid) async {
    if (cid <= 0) return;
    try {
      final List<DanmakuItem> items = await getIt<PiliRepository>().loadDanmaku(
        cid: cid,
      );
      if (!mounted || !identical(_playback, controller)) return;
      controller.setDanmaku(
        items
            .map(
              (DanmakuItem item) => TvDanmakuMessage(
                at: item.time,
                text: item.text,
                color: Color(item.color),
                mode: item.mode,
                fontSize: item.fontSize,
              ),
            )
            .toList(growable: false),
      );
    } catch (_) {
      // Danmaku is decoration; playback must survive an API or parse failure.
    }
  }

  /// Resolves a playable stream for the player's [TvStreamResolver] port.
  ///
  /// This is the seam that keeps `pili_tv_player` free of `pili_tv_data`: the
  /// page owns the session, so the page is what knows how to ask the API, and
  /// the player only ever sees a URL and its mirrors.
  Future<TvStreamSource> _resolveStream({
    required String bvid,
    required int cid,
    int? quality,
  }) async {
    final VideoPlayInfo info = await getIt<PiliRepository>().loadPlayInfo(
      bvid: bvid,
      cid: cid,
      quality: quality,
    );
    return TvStreamSource(
      url: info.url,
      mirrors: info.backupUrls,
      quality: info.quality,
      audioUrl: info.audioUrl,
      audioMirrors: info.audioBackupUrls,
      isDash: info.isDash,
    );
  }

  void _openRelated(VideoCardModel video) {
    // Same-page data switch: change the detail bvid instead of pushing another
    // TvDetailRoute. The route stack stays flat, and Back walks the videos
    // played here via [_history] before leaving the detail page entirely.
    // [_switchTo] also parks the current position and pauses the player until
    // the new detail payload has loaded.
    _switchTo(video.id);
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
      Center(
        child: FittedBox(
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
        ),
      );
}

/// Returns the bvid of the episode after [currentBvid] in [episodes], or null
/// when the season has no next part (not a season, current not found, last
/// episode, or a blank bvid). Kept pure and top-level so连播 ordering is easy
/// to test without a running player.
/// Index of the right-pane tab the remote should open on.
///
/// The route marks 剧集 (0) as initial to serve seasons. A video with no UP
/// collection has nothing there, so it opens on 相关推荐 (1) instead — an
/// empty first pane wastes a D-pad press and looks broken on a TV.
int initialDetailTabIndex({required bool hasSeason}) => hasSeason ? 0 : 1;

String? nextEpisodeBvid(List<VideoSeasonEpisode> episodes, String currentBvid) {
  if (episodes.length < 2) return null;
  final int index = episodes.indexWhere(
    (VideoSeasonEpisode episode) => episode.bvid == currentBvid,
  );
  if (index < 0 || index + 1 >= episodes.length) return null;
  final String next = episodes[index + 1].bvid;
  if (next.isEmpty || next == currentBvid) return null;
  return next;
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
  String get seasonTab => zh ? '剧集' : 'Episodes';
  String get nowPlaying => zh ? '正在播放' : 'Now playing';
  String episode(String number) => zh ? '第 $number 集' : 'Episode $number';
  String seasonEpisodes(String title, int count) =>
      zh ? '$title · 全 $count 集' : '$title · $count episodes';
  String get backToPrevious => zh ? '按返回键回到上一个' : 'Back returns to previous';
  String get noRelated => zh ? '暂无相关推荐' : 'No related videos available';
  String get noEpisodes => zh ? '暂无同 UP 视频' : 'No videos from this uploader';
  String get noSeason => zh ? '该视频暂无选集' : 'No episodes for this video';
  String get sheetHint => zh ? '按返回键关闭' : 'Back closes';
  String get quality => zh ? '画质' : 'Quality';
  String get qualityHint => zh
      ? '1080P 需登录大会员，不可用时自动降级；其余为 720P / 480P / 360P'
      : '1080P needs a VIP account and falls back automatically; MP4: 720P / 480P / 360P';
  String get emptyDetail => zh ? '暂无视频详情' : 'No video details available';

  String moreFromHost(String author) =>
      zh ? '$author · 更多视频' : 'More from $author';
}
