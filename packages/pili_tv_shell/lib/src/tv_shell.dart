library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

/// One destination in the shell sidebar.
///
/// A destination no longer owns a page builder: the content pane is a nested
/// router owned by the caller, so exactly one destination is mounted at a time.
/// The previous `IndexedStack` of every visited destination laid out all of
/// them on every frame and could not be isolated for D-pad focus.
class TvShellSection {
  const TvShellSection({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Sidebar + content shell for a TV application.
///
/// The caller owns `TvEnvironment` / `TvBackDispatcher` and the routing of the
/// content pane; this widget renders the rail, paints the full-screen backdrop
/// and moves focus between the two panes.
class TvShell extends StatefulWidget {
  const TvShell({
    required this.sections,
    required this.selectedIndex,
    required this.onSelect,
    required this.onActivate,
    required this.content,
    this.searchHint,
    this.onSearchActivated,
    super.key,
  });

  final List<TvShellSection> sections;

  /// Index of the highlighted destination, driven by the caller's router.
  final int selectedIndex;

  /// Called when a destination gains focus (preview switch).
  final ValueChanged<int> onSelect;

  /// Called when a destination is confirmed; the caller switches section and
  /// moves focus into the content pane.
  final ValueChanged<int> onActivate;

  /// The content pane, normally a nested `AutoRouter`.
  final Widget content;

  final String? searchHint;
  final VoidCallback? onSearchActivated;

  @override
  State<TvShell> createState() => TvShellState();
}

class TvShellState extends State<TvShell> {
  static const double _sidebarWidth = 128;

  /// Room the rail items keep inside the scroll viewport for their focus rim.
  ///
  /// [TvFocusable] paints the rim *outside* the item box and scales the item
  /// up while focused, so an item flush against the viewport edge gets its
  /// rim clipped on the left and right (and the first item's on top) — the
  /// highlight then reads as a border that is cut off by the screen edge.
  /// 4 px covers a 1 px rim plus the 1.03 scale of a ~116 px wide item.
  static const EdgeInsets _railInset = EdgeInsets.symmetric(
    horizontal: 4,
    vertical: 2,
  );

  /// Owns the full-screen cover painted behind both panes.
  final TvBackdropController _backdrop = TvBackdropController();
  final FocusNode _searchFocusNode = FocusNode(debugLabel: 'TvShell-search');
  late final FocusScopeNode _sidebarScope = FocusScopeNode(
    debugLabel: 'TvShell-sidebar',
    directionalTraversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );
  final FocusScopeNode _contentScope = FocusScopeNode(
    debugLabel: 'TvShell-content',
    directionalTraversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );
  final List<FocusNode> _navNodes = <FocusNode>[];

  /// True while [_claimRail] has a request in flight, so the focus listener
  /// cannot recurse into itself.
  bool _claiming = false;

  /// The route hosting this shell, cached because [_onFocusChanged] runs on
  /// every focus change in the app — i.e. on every D-pad press — and
  /// `ModalRoute.of` is an inherited lookup.
  ModalRoute<Object?>? _hostRoute;

  /// The content node the remote was on when it last left for the sidebar.
  ///
  /// Right from the rail normally enters the first focusable (the tab strip),
  /// but after a grid-to-rail hop the viewer expects to land back on the very
  /// card they left. Restored once, then cleared; a destination change drops
  /// it so a stale cell from the previous section is never revived.
  FocusNode? _lastContentFocus;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _hostRoute = ModalRoute.of(context);
  }

  /// Re-claims the rail whenever focus parks on a bare scope.
  ///
  /// Building the content route installs a new modal scope and drops the
  /// previous target, which would otherwise leave the remote with nothing
  /// focused until the user presses a direction key.
  void _onFocusChanged() {
    if (!mounted || _claiming) return;
    final ModalRoute<Object?>? route = _hostRoute;
    if (route != null && !route.isCurrent) return;
    final FocusNode? focus = FocusManager.instance.primaryFocus;
    if (focus == null) {
      _claimRail();
      return;
    }
    if (focus is FocusScopeNode && focus.focusedChild == null) _claimRail();
  }

  void _claimRail() {
    _claiming = true;
    // A focus request schedules the frame the callback below rides on; without
    // it (or an explicit `ensureVisualUpdate`) the retry would never run.
    WidgetsBinding.instance.ensureVisualUpdate();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _claiming = false;
      if (!mounted) return;
      final int target = widget.selectedIndex;
      if (target < 0 || target >= _navNodes.length) return;
      final FocusNode? focus = FocusManager.instance.primaryFocus;
      if (focus != null && focus.hasFocus && _isInScope(_sidebarScope, focus)) {
        return;
      }
      _navNodes[target].requestFocus();
    });
  }

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_onFocusChanged);
    _syncNodes();
    // The environment picks a fallback target after the first frame; claim the
    // rail afterwards so the remote always starts on the sidebar.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final FocusNode? focus = FocusManager.instance.primaryFocus;
      if (focus != null && focus.hasFocus && _isInScope(_sidebarScope, focus)) {
        return;
      }
      focusSidebar();
    });
  }

  @override
  void didUpdateWidget(TvShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sections.length != widget.sections.length) _syncNodes();
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _lastContentFocus = null;
    }
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_onFocusChanged);
    for (final FocusNode node in _navNodes) {
      node.dispose();
    }
    _searchFocusNode.dispose();
    _sidebarScope.dispose();
    _contentScope.dispose();
    _backdrop.dispose();
    super.dispose();
  }

  void _syncNodes() {
    while (_navNodes.length < widget.sections.length) {
      _navNodes.add(FocusNode(debugLabel: 'TvShell-nav-${_navNodes.length}'));
    }
    while (_navNodes.length > widget.sections.length) {
      _navNodes.removeLast().dispose();
    }
  }

  /// Moves the remote onto the rail, optionally onto a specific destination.
  void focusSidebar([int? index]) {
    if (!mounted) return;
    final FocusNode? leaving = FocusManager.instance.primaryFocus;
    if (leaving != null &&
        _isInScope(_contentScope, leaving) &&
        leaving.canRequestFocus &&
        !leaving.skipTraversal) {
      _lastContentFocus = leaving;
    }
    final int target = index ?? widget.selectedIndex;
    final FocusNode? node = (target >= 0 && target < _navNodes.length)
        ? _navNodes[target]
        : null;
    // Claim now: the request itself schedules the frame the retry needs, and
    // leaving this to the post-frame callback alone is what used to strand the
    // remote on an idle content pane.
    node?.requestFocus();
    WidgetsBinding.instance.ensureVisualUpdate();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final FocusNode? focus = FocusManager.instance.primaryFocus;
      if (focus != null && focus.hasFocus && _isInScope(_sidebarScope, focus)) {
        return;
      }
      node?.requestFocus();
    });
  }

  /// Moves the remote into the content pane (first focusable in reading order).
  ///
  /// Tried synchronously first: the pane is normally already laid out by the
  /// time the user presses Right. The deferred retry only covers the case where
  /// a fresh route is still building — and it must ask for a frame explicitly.
  /// `addPostFrameCallback` does not schedule one, so on an idle UI (no
  /// animations, no scroll) the callback used to sit there forever, which is
  /// exactly the state the remote is pressed in.
  void focusContentPane() {
    if (!mounted) return;
    if (_restoreLastContentFocus()) return;
    if (_focusFirstInContent()) return;
    WidgetsBinding.instance.ensureVisualUpdate();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_focusFirstInContent()) return;
      // Nothing focusable yet: fall back to the geometry-based hop so the
      // remote still lands over the content.
      final int index = widget.selectedIndex;
      if (index < 0 || index >= _navNodes.length) return;
      if (TvNavigation.focusInDirection(
        _navNodes[index],
        TraversalDirection.right,
      )) {
        return;
      }
      _navNodes[index].requestFocus();
    });
  }

  /// Puts the remote back on the grid cell / card it left for the rail.
  ///
  /// The node can be gone after a route or data swap, so this is only ever a
  /// best-effort restore; callers fall through to the first node when it is.
  bool _restoreLastContentFocus() {
    final FocusNode? node = _lastContentFocus;
    _lastContentFocus = null;
    if (node == null || node.context == null) return false;
    if (!_isInScope(_contentScope, node)) return false;
    if (!node.canRequestFocus || node.skipTraversal) return false;
    node.requestFocus();
    return true;
  }

  /// Focuses the first remote-reachable node of the content pane.
  bool _focusFirstInContent() {
    for (final FocusNode node in _contentScope.traversalDescendants) {
      if (node.context == null || !node.canRequestFocus || node.skipTraversal) {
        continue;
      }
      node.requestFocus();
      return true;
    }
    return false;
  }

  /// Drops the page backdrop; the caller invokes this when the destination
  /// changes so a stale cover never bleeds into the next page.
  void clearBackdrop() => _backdrop.show(null);

  KeyEventResult _handleSidebarKey(KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    if (event.logicalKey != LogicalKeyboardKey.arrowRight) {
      return KeyEventResult.ignored;
    }
    if (!_isInScope(_sidebarScope, FocusManager.instance.primaryFocus)) {
      return KeyEventResult.ignored;
    }
    focusContentPane();
    return KeyEventResult.handled;
  }

  KeyEventResult _handleContentKey(BuildContext context, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    if (event.logicalKey != LogicalKeyboardKey.arrowLeft) {
      return KeyEventResult.ignored;
    }
    final FocusNode? focus = FocusManager.instance.primaryFocus;
    if (!_isInScope(_contentScope, focus)) return KeyEventResult.ignored;
    // Let the page move inside itself first; only a real left-edge miss goes
    // back to the rail.
    if (focus != null &&
        TvNavigation.focusInDirection(focus, TraversalDirection.left)) {
      return KeyEventResult.handled;
    }
    TvPaneBoundary.maybeOf(context)?.exitLeft();
    focusSidebar();
    return KeyEventResult.handled;
  }

  bool _isInScope(FocusScopeNode scope, FocusNode? node) =>
      node != null && (node == scope || scope.descendants.contains(node));

  @override
  Widget build(BuildContext context) => Theme(
    data: AppTheme.tv(),
    child: TvBackdropScope(
      controller: _backdrop,
      child: Scaffold(
        // Opaque base so the screen stays dark when no cover is published.
        backgroundColor: TvPalette.background,
        body: SafeArea(
          child: TvNavigation(
            child: AnimatedBuilder(
              animation: _backdrop,
              builder: (BuildContext context, Widget? child) => Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  // Full-bleed background, spanning sidebar and content.
                  // The layer cross-fades when the focused cover changes.
                  TvBackdropLayer(coverUrl: _backdrop.coverUrl),
                  child!,
                ],
              ),
              // Built once: cover changes only rebuild the backdrop layer.
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _buildSidebar(),
                  Expanded(child: _buildContent()),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildSidebar() => SizedBox(
    width: _sidebarWidth,
    child: FocusScope(
      node: _sidebarScope,
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (_, event) => _handleSidebarKey(event),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, TvSpacing.sm, 6, TvSpacing.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _buildSearchEntry(),
              const SizedBox(height: TvSpacing.sm),
              Expanded(
                child: SingleChildScrollView(
                  padding: _railInset,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      // The last section is the account entry: it stays
                      // pinned below the scrollable destinations.
                      for (var i = 0; i < _scrollableCount; i++)
                        _buildNavItem(i),
                      const SizedBox(height: TvSpacing.sm),
                    ],
                  ),
                ),
              ),
              if (_hasPinnedSection) ...<Widget>[
                if (_scrollableCount > 0)
                  Divider(
                    height: 17,
                    thickness: 1,
                    color: TvPalette.outline.withValues(alpha: 0.5),
                  ),
                _buildNavItem(widget.sections.length - 1),
              ],
            ],
          ),
        ),
      ),
    ),
  );

  /// Sections above the pinned account entry.
  int get _scrollableCount =>
      widget.sections.isEmpty ? 0 : widget.sections.length - 1;

  bool get _hasPinnedSection => widget.sections.isNotEmpty;

  Widget _buildSearchEntry() => TvFocusable(
    focusNode: _searchFocusNode,
    // Sits outside the scrolling rail and reveals nothing.
    revealOnFocus: false,
    // With no sections the search entry is the only sidebar target left.
    autofocus: widget.sections.isEmpty,
    onActivate: () => widget.onSearchActivated?.call(),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: TvPalette.outline),
      ),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.search_outlined,
            size: 18,
            color: TvPalette.onBackgroundMuted,
          ),
          const SizedBox(width: TvSpacing.xs),
          Expanded(
            child: Text(
              widget.searchHint ?? t.common.search,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: TvPalette.onBackground,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _buildNavItem(int index) {
    final TvShellSection section = widget.sections[index];
    final bool selected = widget.selectedIndex == index;
    // Builder: the reveal needs a context inside the rail's viewport. The
    // sidebar carries a dozen-plus regions, so the remote can focus an entry
    // that is scrolled out of sight.
    return Builder(
      builder: (BuildContext itemContext) => Padding(
        padding: const EdgeInsets.only(bottom: TvSpacing.xs),
        child: TvFocusable(
          focusNode: _navNodes[index],
          // The rail owns its vertical reveal below; TvFocusable's own reveal
          // would run a second, differently-aligned scroll animation on the
          // same viewport — the two fought and read as sidebar wobble.
          revealOnFocus: false,
          // The rail owns the remote on startup; the content pane never
          // autofocuses, so the first destination must claim it.
          autofocus: index == 0,
          onActivate: () => widget.onActivate(index),
          onFocusChanged: (bool focused) {
            if (!focused) return;
            widget.onSelect(index);
            // Deferred: focus can change in the middle of a build, and the
            // reveal starts a scroll animation. Only scrolls when the entry
            // is actually outside the viewport — moving between visible
            // entries never shifts the rail.
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted || !itemContext.mounted) return;
              revealInScrollable(itemContext);
            });
          },
          // Selection is expressed by the indicator, icon and label only;
          // a filled background behind the item would compete with the backdrop.
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: TvSpacing.xs,
              vertical: 6,
            ),
            child: Row(
              children: <Widget>[
                AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 3,
                  height: 22,
                  decoration: BoxDecoration(
                    color: selected ? TvPalette.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: TvSpacing.sm),
                Icon(
                  selected ? section.selectedIcon : section.icon,
                  size: 18,
                  color: selected
                      ? TvPalette.primary
                      : TvPalette.onBackgroundMuted,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    section.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected
                          ? TvPalette.onBackground
                          : TvPalette.onBackgroundMuted,
                      fontSize: 15,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (widget.sections.isEmpty) {
      return Center(
        child: Text(
          t.placeholder.title,
          style: const TextStyle(
            color: TvPalette.onBackgroundMuted,
            fontSize: 24,
          ),
        ),
      );
    }
    return TvPaneBoundary(
      onExitLeft: focusSidebar,
      // The sidebar is the content pane's only neighbour, so its right edge
      // also maps back to it: a grid's last column has nowhere else to go, and
      // "keep pressing right" is how a TV user gets back to the nav rail.
      onExitRight: focusSidebar,
      child: FocusScope(
        node: _contentScope,
        child: Builder(
          builder: (BuildContext context) => Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onKeyEvent: (_, event) => _handleContentKey(context, event),
            child: widget.content,
          ),
        ),
      ),
    );
  }
}
