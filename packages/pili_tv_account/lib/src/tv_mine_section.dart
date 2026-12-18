library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

import 'auth/auth_controller.dart';
import 'auth/auth_labels.dart';
import 'providers/auth_providers.dart';
import 'providers/cache_provider.dart';
import 'providers/nav_stat_provider.dart';
import 'providers/privacy_provider.dart';
import 'providers/user_library_provider.dart';

/// One selectable destination inside the "Mine" section.
class _MineEntry {
  const _MineEntry({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.hint,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final String hint;
}

/// "Mine" section: the account header plus the destinations that used to live
/// in the sidebar (following feed and settings), with QR sign-in on demand.
class TvMineSection extends ConsumerStatefulWidget {
  const TvMineSection({this.onOpenVideo, super.key});

  /// Host-provided navigation into the full-screen detail route. The account
  /// package deliberately does not depend on the app's router.
  final ValueChanged<String>? onOpenVideo;

  @override
  ConsumerState<TvMineSection> createState() => _TvMineSectionState();
}

class _TvMineSectionState extends ConsumerState<TvMineSection> {
  /// Destination order mirrors PiliPlus' `MineTabType`: favourite first (its
  /// default tab), then history, watch later and subscriptions — the settings
  /// row stays last because it is a TV-only destination, not a library tab.
  static const int _favoritesIndex = 0;
  static const int _historyIndex = 1;
  static const int _watchLaterIndex = 2;
  static const int _subscriptionsIndex = 3;

  /// Index of the settings entry inside [_destinations].
  static const int _settingsIndex = 4;

  /// Left rail / right pane split, in twentieths of the content width.
  ///
  /// A proportional split keeps the card-style rail visually in step with the
  /// preview pane instead of pinning it to a pixel width that only looked
  /// right on one TV panel.
  static const int _railFlex = 1;
  static const int _previewFlex = 4;

  static const double _avatarSize = 56;

  /// Height of one counter tile; keeps every stat target TV-friendly.
  static const double _statTileHeight = 48;

  /// Smallest tappable/focusable box the D-pad should ever have to land on.
  static const BoxConstraints _minTarget = BoxConstraints(minHeight: 48);

  int _selected = 0;

  final FocusNode _favoritesNode = FocusNode(debugLabel: 'TvMine-favorites');
  final FocusNode _historyNode = FocusNode(debugLabel: 'TvMine-history');
  final FocusNode _watchLaterNode = FocusNode(debugLabel: 'TvMine-watchLater');
  final FocusNode _subscriptionsNode = FocusNode(
    debugLabel: 'TvMine-subscriptions',
  );
  final FocusNode _settingsNode = FocusNode(debugLabel: 'TvMine-settings');
  final FocusNode _signOutNode = FocusNode(debugLabel: 'TvMine-signOut');
  final FocusNode _loginNode = FocusNode(debugLabel: 'TvMine-login');
  final FocusNode _loginButtonNode = FocusNode(
    debugLabel: 'TvMine-loginButton',
  );
  final FocusNode _statsNode = FocusNode(debugLabel: 'TvMine-stats');

  /// Caller-owned first cell of the right-hand grid; the rail entries hand
  /// focus to it directly instead of trusting D-pad geometry.
  final FocusNode _gridFirstNode = FocusNode(debugLabel: 'TvMine-gridFirst');
  final FocusNode _folderBackNode = FocusNode(debugLabel: 'TvMine-folderBack');
  final FocusNode _retryNode = FocusNode(debugLabel: 'TvMine-retry');

  /// Pane headers mirror PiliPlus' per-tab refresh button. Separate nodes keep
  /// the folder grid and the video feed from ever sharing one attached node.
  final FocusNode _folderRefreshNode = FocusNode(
    debugLabel: 'TvMine-folderRefresh',
  );
  final FocusNode _feedRefreshNode = FocusNode(
    debugLabel: 'TvMine-feedRefresh',
  );

  // Settings targets. The density nodes also make Right from the settings rail
  // entry deterministic; before this, _focusPreview had no attached target and
  // the remote could not enter the settings pane at all.
  final FocusNode _densityLooseNode = FocusNode(
    debugLabel: 'TvMine-densityLoose',
  );
  final FocusNode _densityCompactNode = FocusNode(
    debugLabel: 'TvMine-densityCompact',
  );
  final FocusNode _privacyNode = FocusNode(debugLabel: 'TvMine-privacy');
  final FocusNode _cacheClearNode = FocusNode(debugLabel: 'TvMine-cacheClear');
  final FocusNode _switchAccountNode = FocusNode(
    debugLabel: 'TvMine-switchAccount',
  );
  final FocusNode _switchAccountConfirmNode = FocusNode(
    debugLabel: 'TvMine-switchAccountConfirm',
  );
  final FocusNode _switchAccountCancelNode = FocusNode(
    debugLabel: 'TvMine-switchAccountCancel',
  );

  bool _clearingCache = false;
  bool _confirmSwitchAccount = false;

  /// Set while a favourites folder's videos are shown instead of the folder
  /// list. Back returns to the list before it returns to the rail.
  UserFolder? _activeFolder;

  @override
  void dispose() {
    _favoritesNode.dispose();
    _historyNode.dispose();
    _watchLaterNode.dispose();
    _subscriptionsNode.dispose();
    _settingsNode.dispose();
    _signOutNode.dispose();
    _loginNode.dispose();
    _loginButtonNode.dispose();
    _statsNode.dispose();
    _gridFirstNode.dispose();
    _folderBackNode.dispose();
    _retryNode.dispose();
    _folderRefreshNode.dispose();
    _feedRefreshNode.dispose();
    _densityLooseNode.dispose();
    _densityCompactNode.dispose();
    _privacyNode.dispose();
    _cacheClearNode.dispose();
    _switchAccountNode.dispose();
    _switchAccountConfirmNode.dispose();
    _switchAccountCancelNode.dispose();
    super.dispose();
  }

  bool get _isEnglish => LocaleSettings.currentLocale == AppLocale.en;

  String get _densityLabel => _isEnglish ? 'Layout density' : '布局密度';

  String get _looseLabel => _isEnglish ? 'Loose · 3 per row' : '宽松 · 每行 3 个';

  String get _compactLabel =>
      _isEnglish ? 'Compact · 4 per row' : '紧凑 · 每行 4 个';

  String get _densityNote => _isEnglish
      ? 'Takes effect once you go back to Home or a category page.'
      : '切换后回到首页/分区页即生效';

  FocusNode get _densitySelectedNode =>
      TvLayoutSettings.gridColumns.value == TvLayoutSettings.compactColumns
      ? _densityCompactNode
      : _densityLooseNode;

  FocusNode get _densityOtherNode =>
      TvLayoutSettings.gridColumns.value == TvLayoutSettings.compactColumns
      ? _densityLooseNode
      : _densityCompactNode;

  /// QR-flow labels that the shared slang catalog does not cover yet.
  AuthLabels get _labels => AuthLabels.current();

  List<_MineEntry> get _destinations => <_MineEntry>[
    _MineEntry(
      icon: Icons.favorite_border,
      selectedIcon: Icons.favorite,
      label: _labels.favorites,
      hint: _labels.favoritesHint,
    ),
    _MineEntry(
      icon: Icons.history,
      selectedIcon: Icons.history,
      label: _labels.history,
      hint: _labels.historyHint,
    ),
    _MineEntry(
      icon: Icons.watch_later_outlined,
      selectedIcon: Icons.watch_later,
      label: _labels.watchLater,
      hint: _labels.watchLaterHint,
    ),
    _MineEntry(
      icon: Icons.subscriptions_outlined,
      selectedIcon: Icons.subscriptions,
      label: _labels.subscriptions,
      hint: _labels.subscriptionsHint,
    ),
    _MineEntry(
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
      label: t.mine.settings,
      hint: t.mine.settingsHint,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final AuthSession session = ref.watch(authSessionProvider);
    final List<_MineEntry> destinations = _destinations;

    return TvPageRoot(
      child: TvBackScope(
        onBack: () {
          if (_selected == _favoritesIndex && _activeFolder != null) {
            _closeFolder();
            return true;
          }
          return false;
        },
        child: FocusTraversalGroup(
          // Material, not a plain box: the page is a root route with no Scaffold
          // above it, and `Text` without a Material ancestor inherits the debug
          // fallback style (white text with an underline).
          child: Material(
            color: TvPalette.background,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                TvSpacing.lg,
                TvSpacing.md,
                TvSpacing.lg,
                TvSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _buildHeader(session),
                  const SizedBox(height: TvSpacing.sm),
                  _buildStats(session),
                  const SizedBox(height: TvSpacing.md),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Expanded(
                          flex: _railFlex,
                          child: _buildEntries(session),
                        ),
                        const SizedBox(width: TvSpacing.md),
                        Expanded(
                          flex: _previewFlex,
                          child: _buildPreview(destinations),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Account header
  // ---------------------------------------------------------------------------

  Widget _buildHeader(AuthSession session) {
    final bool loggedIn = session.isLogin;
    // PiliPlus colours annual VIP nicknames with the VIP colour; the TV palette
    // uses the same pink accent for that identity marker.
    final bool annualVip =
        loggedIn && session.vipStatus > 0 && session.vipType == 2;
    return Row(
      children: <Widget>[
        _buildAvatar(session),
        const SizedBox(width: TvSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                loggedIn
                    ? (session.uname.trim().isEmpty
                          ? _labels.account
                          : session.uname)
                    : t.mine.guest,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: annualVip ? TvPalette.primary : TvPalette.onBackground,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              if (loggedIn)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        _buildLevelBadge(session.level),
                        if (session.vipStatus > 0) ...<Widget>[
                          const SizedBox(width: TvSpacing.xs),
                          _buildVipBadge(),
                        ],
                        if (session.isSeniorMember == 1) ...<Widget>[
                          const SizedBox(width: TvSpacing.xs),
                          _buildSeniorBadge(),
                        ],
                        if (session.mid > 0) ...<Widget>[
                          const SizedBox(width: TvSpacing.sm),
                          Text(
                            '${_labels.uid}: ${session.mid}',
                            style: const TextStyle(
                              color: TvPalette.onBackgroundMuted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (session.nextExp > session.currentExp)
                      _buildLevelProgress(session),
                  ],
                )
              else
                Text(
                  t.mine.loginHint,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: TvPalette.onBackgroundMuted,
                    fontSize: 14,
                  ),
                ),
            ],
          ),
        ),
        if (!loggedIn) ...<Widget>[
          const SizedBox(width: TvSpacing.md),
          TvFocusable(
            focusNode: _loginButtonNode,
            autofocus: true,
            onActivate: () => unawaited(_requireSignIn()),
            child: Container(
              constraints: _minTarget,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(
                horizontal: TvSpacing.md,
                vertical: TvSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: TvPalette.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                t.mine.login,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// Guest avatar: the picture itself is the sign-in target, so a remote
  /// without the side button still has a reachable entry point.
  Widget _buildAvatar(AuthSession session) {
    final bool hasFace = session.isLogin && session.face.trim().isNotEmpty;
    final Widget circle = Container(
      width: _avatarSize,
      height: _avatarSize,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised,
        shape: BoxShape.circle,
        border: Border.all(
          color: session.isLogin ? TvPalette.outline : TvPalette.primary,
        ),
      ),
      child: hasFace
          ? TvNetworkImage(session.face)
          : const Icon(
              Icons.person_outline,
              size: 30,
              color: TvPalette.onBackgroundMuted,
            ),
    );
    if (session.isLogin) {
      // PiliPlus overlays the VIP icon on the avatar as well as naming it in
      // the profile row; keep the same cue without covering the face.
      if (session.vipStatus <= 0) return circle;
      return Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          circle,
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 19,
              height: 19,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: TvPalette.primary,
                shape: BoxShape.circle,
                border: Border.all(color: TvPalette.background, width: 2),
              ),
              child: const Icon(Icons.star, size: 11, color: Colors.white),
            ),
          ),
        ],
      );
    }

    return TvFocusable(
      focusNode: _loginNode,
      onActivate: () => unawaited(_requireSignIn()),
      child: SizedBox(
        width: _avatarSize,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            circle,
            const SizedBox(height: 2),
            Text(
              _labels.tapToLogin,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.fade,
              style: const TextStyle(
                color: TvPalette.secondary,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Relationship counters
  // ---------------------------------------------------------------------------

  /// One row of account counters under the header (dynamic / following /
  /// follower / coins), plus a focusable refresh.
  ///
  /// The numbers read `-` until [navStatProvider] resolves — and stay `-` for a
  /// guest, whose counters are unknown rather than zero.
  Widget _buildStats(AuthSession session) {
    final AsyncValue<NavStat?> async = ref.watch(navStatProvider);
    final NavStat? stat = async.value;
    final Translations tr = Translations.of(context);

    return Wrap(
      spacing: TvSpacing.sm,
      runSpacing: TvSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        _statTile(
          icon: Icons.dynamic_feed_outlined,
          label: tr.mine.dynamic,
          value: _formatCount(stat?.dynamicCount),
        ),
        _statTile(
          icon: Icons.favorite_border,
          label: _labels.following,
          value: _formatCount(stat?.following),
        ),
        _statTile(
          icon: Icons.people_outline,
          label: _labels.follower,
          value: _formatCount(stat?.follower),
        ),
        _statTile(
          icon: Icons.monetization_on_outlined,
          label: _labels.coins,
          value: session.isLogin ? _formatMoney(session.money) : '-',
        ),
        _statTile(
          icon: Icons.trending_up,
          label: _labels.experience,
          value: session.isLogin ? '${session.experience}' : '-',
        ),
        if (session.isLogin)
          TvFocusable(
            focusNode: _statsNode,
            onActivate: () => ref.invalidate(navStatProvider),
            child: Container(
              height: _statTileHeight,
              padding: const EdgeInsets.symmetric(horizontal: TvSpacing.md),
              decoration: BoxDecoration(
                color: TvPalette.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: TvPalette.outline),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    async.isLoading ? Icons.hourglass_top : Icons.refresh,
                    size: 18,
                    color: TvPalette.onBackgroundMuted,
                  ),
                  const SizedBox(width: TvSpacing.xs),
                  Text(
                    _labels.refreshStats,
                    style: const TextStyle(
                      color: TvPalette.onBackgroundMuted,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _statTile({
    required IconData icon,
    required String label,
    required String value,
  }) => Container(
    height: _statTileHeight,
    padding: const EdgeInsets.symmetric(horizontal: TvSpacing.md),
    decoration: BoxDecoration(
      color: TvPalette.surface,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: TvPalette.outline),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 18, color: TvPalette.onBackgroundMuted),
        const SizedBox(width: TvSpacing.xs),
        Text(
          value,
          style: const TextStyle(
            color: TvPalette.onBackground,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: TvSpacing.xs),
        Text(
          label,
          style: const TextStyle(
            color: TvPalette.onBackgroundMuted,
            fontSize: 13,
          ),
        ),
      ],
    ),
  );

  /// Compact counter text: `-` while unknown, `1.2万` past ten thousand.
  static String _formatCount(int? value) {
    if (value == null) return '-';
    if (value < 10000) return '$value';
    final double wan = value / 10000;
    final String text = wan >= 100
        ? wan.toStringAsFixed(0)
        : wan.toStringAsFixed(1);
    return '${text.replaceAll(RegExp(r'\.0$'), '')}万';
  }

  static String _formatMoney(double value) {
    if (value <= 0) return '0';
    return value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(1);
  }

  Widget _buildLevelBadge(int level) => Container(
    padding: const EdgeInsets.symmetric(horizontal: TvSpacing.sm, vertical: 2),
    decoration: BoxDecoration(
      color: TvPalette.surfaceRaised,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: TvPalette.primary),
    ),
    child: Text(
      'Lv$level',
      style: const TextStyle(
        color: TvPalette.primary,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  /// Level progress mirrors the phone client: current/next EXP plus a bar.
  Widget _buildLevelProgress(AuthSession session) {
    final double fraction = (session.currentExp / session.nextExp).clamp(
      0.0,
      1.0,
    );
    return Padding(
      padding: const EdgeInsets.only(top: TvSpacing.xs),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: 160,
            height: 4,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: fraction,
                backgroundColor: TvPalette.outline,
                color: TvPalette.primary,
                minHeight: 4,
              ),
            ),
          ),
          const SizedBox(width: TvSpacing.sm),
          Text(
            '${_labels.experience} ${session.currentExp}/${session.nextExp}',
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVipBadge() => Container(
    padding: const EdgeInsets.symmetric(horizontal: TvSpacing.sm, vertical: 2),
    decoration: BoxDecoration(
      color: TvPalette.surfaceRaised,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: TvPalette.secondary),
    ),
    child: Text(
      _labels.vip,
      style: const TextStyle(
        color: TvPalette.secondary,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  /// PiliPlus marks senior members on the level picture; the TV profile uses
  /// a plain `LvN` chip, so the distinct membership gets its own chip.
  Widget _buildSeniorBadge() => Container(
    padding: const EdgeInsets.symmetric(horizontal: TvSpacing.sm, vertical: 2),
    decoration: BoxDecoration(
      color: TvPalette.surfaceRaised,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: TvPalette.onBackgroundMuted),
    ),
    child: Text(
      _labels.seniorVip,
      style: const TextStyle(
        color: TvPalette.onBackgroundMuted,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  // ---------------------------------------------------------------------------
  // Left rail
  // ---------------------------------------------------------------------------

  /// Vertical rail of destinations.
  ///
  /// Up/Down are handled here instead of by geometry: the preview pane sits to
  /// the right *and* below the rail, so a geometric "down" from 我的收藏 lands
  /// on the folder grid and the remote never reaches 稍后再看 at all. Right
  /// hands over to the pane, which is what a two-pane TV page promises.
  Widget _buildEntries(AuthSession session) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onKeyEvent: (_, KeyEvent event) => _handleRailKey(event, session),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (int i = 0; i < _destinations.length; i++) _buildEntry(i, session),
        if (session.isLogin) _buildSignOutEntry(),
      ],
    ),
  );

  KeyEventResult _handleRailKey(KeyEvent event, AuthSession session) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final List<FocusNode> order = <FocusNode>[
      for (int i = 0; i < _destinations.length; i++) _nodeForDestination(i),
      if (session.isLogin) _signOutNode,
    ];
    final FocusNode? primary = FocusManager.instance.primaryFocus;
    final int index = order.indexOf(primary ?? _favoritesNode);
    if (index < 0) return KeyEventResult.ignored;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowDown:
        if (index + 1 < order.length) order[index + 1].requestFocus();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowUp:
        if (index > 0) order[index - 1].requestFocus();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowRight:
        _focusPreview();
        return KeyEventResult.handled;
      default:
        return KeyEventResult.ignored;
    }
  }

  FocusNode _nodeForDestination(int index) => switch (index) {
    _favoritesIndex => _favoritesNode,
    _historyIndex => _historyNode,
    _watchLaterIndex => _watchLaterNode,
    _subscriptionsIndex => _subscriptionsNode,
    _ => _settingsNode,
  };

  Widget _buildEntry(int index, AuthSession session) {
    final _MineEntry entry = _destinations[index];
    final bool selected = _selected == index;

    return Padding(
      padding: const EdgeInsets.only(bottom: TvSpacing.sm),
      child: TvFocusable(
        focusNode: _nodeForDestination(index),
        // The page is a root route: nothing hands it focus, so the rail claims
        // the remote itself. Autofocus, not a post-frame request, so the scope
        // is claimed before TvEnvironment's own first-target pick.
        autofocus: index == 0 && session.isLogin,
        onActivate: () => unawaited(_enter(index)),
        onFocusChanged: (bool focused) {
          if (focused) _select(index);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          constraints: _minTarget,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(
            horizontal: TvSpacing.sm,
            vertical: TvSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: selected ? TvPalette.surfaceRaised : TvPalette.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? TvPalette.primary : TvPalette.outline,
            ),
          ),
          child: Row(
            children: <Widget>[
              Icon(
                selected ? entry.selectedIcon : entry.icon,
                size: 22,
                color: selected
                    ? TvPalette.primary
                    : TvPalette.onBackgroundMuted,
              ),
              const SizedBox(width: TvSpacing.sm),
              Expanded(
                child: Text(
                  entry.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected
                        ? TvPalette.onBackground
                        : TvPalette.onBackgroundMuted,
                    fontSize: 17,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                size: 20,
                color: TvPalette.onBackgroundMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Sign-out row: only exists while a session is active, and never becomes
  /// the selected destination (it acts instead of previewing).
  Widget _buildSignOutEntry() => Padding(
    padding: const EdgeInsets.only(bottom: TvSpacing.sm),
    child: TvFocusable(
      focusNode: _signOutNode,
      onActivate: () => unawaited(_signOut()),
      child: Container(
        constraints: _minTarget,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(
          horizontal: TvSpacing.sm,
          vertical: TvSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: TvPalette.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: TvPalette.outline),
        ),
        child: Row(
          children: <Widget>[
            const Icon(Icons.logout_rounded, size: 22, color: TvPalette.error),
            const SizedBox(width: TvSpacing.sm),
            Expanded(
              child: Text(
                _labels.signOut,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: TvPalette.onBackgroundMuted,
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 20,
              color: TvPalette.onBackgroundMuted,
            ),
          ],
        ),
      ),
    ),
  );

  // ---------------------------------------------------------------------------
  // Right pane
  // ---------------------------------------------------------------------------

  Widget _buildPreview(List<_MineEntry> destinations) {
    // A left-edge miss inside the pane (first column of the grid, the "back to
    // folders" button) returns the remote to the rail it came from.
    final Widget pane = _selected == _settingsIndex
        ? _buildSettingsPreview()
        : _buildLibraryPreview(destinations[_selected]);
    return TvPaneBoundary(
      onExitLeft: () => _nodeForDestination(_selected).requestFocus(),
      child: pane,
    );
  }

  /// Real account-library content: favourites, watch later and history.
  ///
  /// Guests get a focusable sign-in target instead of a fake list; a failed
  /// request gets a retry target instead of offline samples.
  Widget _buildLibraryPreview(_MineEntry entry) {
    final AuthSession session = ref.watch(authSessionProvider);
    if (!session.isLogin) return _buildSignInPrompt(entry);
    if (ref.watch(authPrivacyProvider)) {
      return _buildPrivacyLibraryPrompt(entry);
    }
    // The TV data layer has no subscription endpoint (only favourites, watch
    // later and history). Disclose that plainly instead of showing an empty or
    // — worse — a fake list.
    if (_selected == _subscriptionsIndex) {
      return _buildSubscriptionsUnavailable();
    }
    if (_selected == _favoritesIndex && _activeFolder == null) {
      return _buildFoldersPreview();
    }
    final UserFeedKey key = switch (_selected) {
      _historyIndex => (kind: UserFeedKind.history, id: 0),
      _watchLaterIndex => (kind: UserFeedKind.watchLater, id: 0),
      _ => (kind: UserFeedKind.favorites, id: _activeFolder?.id ?? 0),
    };
    return _buildVideoFeedPreview(entry, key);
  }

  /// PiliPlus' incognito mode is reflected in the library pane as an explicit
  /// state rather than a misleading empty list. The button turns it off and
  /// re-focuses the refreshed pane.
  Widget _buildPrivacyLibraryPrompt(_MineEntry entry) => _panel(
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(
            Icons.privacy_tip_outlined,
            size: 56,
            color: TvPalette.outline,
          ),
          const SizedBox(height: TvSpacing.md),
          Text(
            entry.label,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: TvSpacing.xs),
          Text(
            _labels.privacyLibraryHint,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: TvSpacing.md),
          _panelButton(
            node: _gridFirstNode,
            label: _labels.disablePrivacy,
            onActivate: () {
              ref.read(authPrivacyProvider.notifier).set(false);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) _focusPreview();
              });
            },
          ),
        ],
      ),
    ),
  );

  /// Honest disclosure for the subscription destination: the entry exists on
  /// PC, but this TV build has no data source behind it. No focusable decoy is
  /// added — the remote simply stays on the rail, which is the only actionable
  /// place in the pane.
  Widget _buildSubscriptionsUnavailable() => _panel(
    child: _centerStatus(
      Icons.subscriptions_outlined,
      _labels.subscriptionUnavailable,
      subtitle: _labels.subscriptionUnavailableHint,
    ),
  );

  Widget _buildSignInPrompt(_MineEntry entry) => _panel(
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(entry.selectedIcon, size: 56, color: TvPalette.outline),
          const SizedBox(height: TvSpacing.md),
          Text(
            entry.label,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: TvSpacing.xs),
          Text(
            _labels.libraryLoginHint,
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: TvSpacing.md),
          _panelButton(
            node: _gridFirstNode,
            label: t.mine.login,
            onActivate: () => unawaited(_requireSignIn()),
          ),
        ],
      ),
    ),
  );

  Widget _buildFoldersPreview() {
    final AsyncValue<List<UserFolder>> async = ref.watch(favFoldersProvider);
    return _panel(
      child: Padding(
        padding: const EdgeInsets.all(TvSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                const Icon(Icons.favorite, size: 20, color: TvPalette.primary),
                const SizedBox(width: TvSpacing.sm),
                Expanded(
                  child: Text(
                    _labels.favorites,
                    style: const TextStyle(
                      color: TvPalette.onBackground,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (async.value != null)
                  Text(
                    '${async.value!.length}',
                    style: const TextStyle(
                      color: TvPalette.onBackgroundMuted,
                      fontSize: 15,
                    ),
                  ),
                const SizedBox(width: TvSpacing.sm),
                _paneIconButton(
                  node: _folderRefreshNode,
                  icon: async.isLoading ? Icons.hourglass_top : Icons.refresh,
                  label: _labels.refreshList,
                  onActivate: () => ref.invalidate(favFoldersProvider),
                ),
              ],
            ),
            const SizedBox(height: TvSpacing.sm),
            Expanded(
              child: async.isLoading && async.value == null
                  ? _centerStatus(Icons.hourglass_top, t.common.loading)
                  : async.hasError && async.value == null
                  ? _centerStatus(
                      Icons.error_outline,
                      t.common.error,
                      action: _panelButton(
                        node: _retryNode,
                        label: t.common.retry,
                        onActivate: () => ref.invalidate(favFoldersProvider),
                      ),
                    )
                  : (async.value ?? const <UserFolder>[]).isEmpty
                  ? _centerStatus(Icons.favorite_border, _labels.noFolders)
                  : TvGrid<UserFolder>(
                      items: async.value!,
                      crossAxisCount: 3,
                      spacing: TvSpacing.sm,
                      childAspectRatio: 1.05,
                      firstNode: _gridFirstNode,
                      onExitUp: () => _folderRefreshNode.requestFocus(),
                      onItemActivate: (int index) =>
                          _openFolder(async.value![index]),
                      itemBuilder:
                          (BuildContext context, UserFolder folder, _) =>
                              _folderTile(folder),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _folderTile(UserFolder folder) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            color: TvPalette.surfaceRaised,
            child: folder.coverUrl.isEmpty
                ? const Icon(
                    Icons.favorite_border,
                    size: 44,
                    color: TvPalette.onBackgroundMuted,
                  )
                : TvNetworkImage(folder.coverUrl, fadeIn: false),
          ),
        ),
      ),
      const SizedBox(height: TvSpacing.xs),
      Text(
        folder.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: TvPalette.onBackground,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      Text(
        '${folder.count} ${_labels.videos}',
        style: const TextStyle(
          color: TvPalette.onBackgroundMuted,
          fontSize: 12,
        ),
      ),
    ],
  );

  Widget _buildVideoFeedPreview(_MineEntry entry, UserFeedKey key) {
    final UserFeedState feed = ref.watch(userFeedProvider(key));

    // A newly selected feed starts idle; kick it off after the frame so the
    // provider is never mutated from inside build.
    if (!feed.isLoading &&
        feed.items.isEmpty &&
        feed.error == null &&
        feed.page == 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ref.read(userFeedProvider(key).notifier).load();
      });
    }

    return _panel(
      child: Padding(
        padding: const EdgeInsets.all(TvSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Every list keeps a titled header with its own refresh target,
            // the way PiliPlus gives each mine tab a refresh action. Inside a
            // favourites folder the back target leads the row so Up from the
            // grid has an obvious place to land.
            Row(
              children: <Widget>[
                if (_activeFolder != null) ...<Widget>[
                  _panelButton(
                    node: _folderBackNode,
                    label: _labels.backToFolders,
                    onActivate: _closeFolder,
                  ),
                  const SizedBox(width: TvSpacing.sm),
                ],
                Icon(
                  _activeFolder != null
                      ? Icons.folder_open
                      : entry.selectedIcon,
                  size: 20,
                  color: TvPalette.primary,
                ),
                const SizedBox(width: TvSpacing.xs),
                Expanded(
                  child: Text(
                    _activeFolder?.name ?? entry.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: TvPalette.onBackground,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (_activeFolder != null)
                  Text(
                    '${_activeFolder!.count} ${_labels.videos}',
                    style: const TextStyle(
                      color: TvPalette.onBackgroundMuted,
                      fontSize: 13,
                    ),
                  ),
                const SizedBox(width: TvSpacing.sm),
                _paneIconButton(
                  node: _feedRefreshNode,
                  icon: feed.isLoading ? Icons.hourglass_top : Icons.refresh,
                  label: _labels.refreshList,
                  onActivate: () => unawaited(
                    ref.read(userFeedProvider(key).notifier).load(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: TvSpacing.sm),
            Expanded(
              child: feed.isLoading && feed.items.isEmpty
                  ? _centerStatus(Icons.hourglass_top, t.common.loading)
                  : feed.error != null && feed.items.isEmpty
                  ? _centerStatus(
                      Icons.error_outline,
                      t.common.error,
                      subtitle: feed.error.toString(),
                      action: _panelButton(
                        node: _retryNode,
                        label: t.common.retry,
                        onActivate: () => unawaited(
                          ref.read(userFeedProvider(key).notifier).retry(),
                        ),
                      ),
                    )
                  : feed.items.isEmpty
                  ? _centerStatus(Icons.video_library_outlined, entry.hint)
                  : _buildAccountGrid(feed, key),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountGrid(
    UserFeedState feed,
    UserFeedKey key,
  ) => ValueListenableBuilder<int>(
    valueListenable: TvLayoutSettings.gridColumns,
    builder: (BuildContext context, int columns, Widget? _) =>
        TvGrid<VideoCardModel>(
          items: feed.items,
          crossAxisCount: columns,
          spacing: TvLayoutSettings.spacingFor(columns),
          childAspectRatio: TvLayoutSettings.aspectRatioFor(columns),
          firstNode: _gridFirstNode,
          // Up from the first row lands on the pane header; in a folder it
          // lands on the back button before the refresh control.
          onExitUp: () =>
              (_activeFolder != null ? _folderBackNode : _feedRefreshNode)
                  .requestFocus(),
          onItemFocused: (int index) {
            // A fixed `-3` threshold missed the first cell of the last row in
            // the compact 4-column layout. Compare rows using the live column
            // count so arriving from any direction prefetches the next page.
            final bool lastRow =
                index ~/ columns >= (feed.items.length - 1) ~/ columns;
            if (lastRow && feed.hasMore) {
              unawaited(ref.read(userFeedProvider(key).notifier).loadMore());
            }
          },
          onItemActivate: (int index) =>
              widget.onOpenVideo?.call(feed.items[index].id),
          itemBuilder:
              (BuildContext context, VideoCardModel video, int index) =>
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
                  ),
        ),
  );

  Widget _centerStatus(
    IconData icon,
    String message, {
    String? subtitle,
    Widget? action,
  }) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 48, color: TvPalette.outline),
        const SizedBox(height: TvSpacing.sm),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: TvPalette.onBackground, fontSize: 17),
        ),
        if (subtitle != null) ...<Widget>[
          const SizedBox(height: TvSpacing.xs),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 13,
            ),
          ),
        ],
        if (action != null) ...<Widget>[
          const SizedBox(height: TvSpacing.md),
          action,
        ],
      ],
    ),
  );

  Widget _panelButton({
    required FocusNode node,
    required String label,
    required VoidCallback onActivate,
  }) => TvFocusable(
    focusNode: node,
    onActivate: onActivate,
    child: Container(
      constraints: _minTarget,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(
        horizontal: TvSpacing.md,
        vertical: TvSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: TvPalette.outline),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: TvPalette.onBackground,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );

  Widget _settingsHeading(IconData icon, String label) => Row(
    children: <Widget>[
      Icon(icon, size: 18, color: TvPalette.primary),
      const SizedBox(width: TvSpacing.xs),
      Expanded(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: TvPalette.onBackgroundMuted,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
      ),
    ],
  );

  /// One settings action with a value pill. The whole row is the focus target,
  /// so the remote never has to land on a tiny switch or icon.
  Widget _buildSettingRow({
    required FocusNode node,
    required IconData icon,
    required String label,
    required String hint,
    required String value,
    required VoidCallback onActivate,
  }) => TvFocusable(
    focusNode: node,
    onActivate: onActivate,
    child: Container(
      constraints: _minTarget,
      padding: const EdgeInsets.symmetric(
        horizontal: TvSpacing.md,
        vertical: TvSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TvPalette.outline),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, size: 20, color: TvPalette.primary),
          const SizedBox(width: TvSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: TvPalette.onBackground,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  hint,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: TvPalette.onBackgroundMuted,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          if (value.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: TvSpacing.sm),
              child: Text(
                value,
                style: const TextStyle(
                  color: TvPalette.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    ),
  );

  String _cacheSummary(CacheStats stats) {
    if (stats.totalEntries == 0) return _labels.cacheEmpty;
    return '${stats.totalEntries}'
        ' · ${stats.feedPages} ${_labels.cacheFeedPages}'
        ' · ${stats.videos} ${_labels.cacheVideos}'
        ' · ${stats.details} ${_labels.cacheDetails}'
        ' · ${stats.commentPages} ${_labels.cacheComments}';
  }

  void _clearCache() {
    if (_clearingCache) return;
    setState(() => _clearingCache = true);
    getIt<CacheStore>().clear().whenComplete(() {
      if (!mounted) return;
      ref.invalidate(cacheStatsProvider);
      setState(() => _clearingCache = false);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _cacheClearNode.requestFocus();
      });
    });
  }

  void _cancelSwitchAccount() {
    setState(() => _confirmSwitchAccount = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _switchAccountNode.requestFocus();
    });
  }

  Future<void> _switchAccount() async {
    if (!_confirmSwitchAccount) return;
    setState(() => _confirmSwitchAccount = false);
    await ref.read(authSessionProvider.notifier).signOut();
    ref.invalidate(authPrivacyProvider);
    if (!mounted) return;
    await _requireSignIn();
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _settingsNode.requestFocus();
    });
  }

  /// Square icon target used by pane headers; keeps a 48dp D-pad landing area
  /// while staying visually lighter than the text buttons.
  Widget _paneIconButton({
    required FocusNode node,
    required IconData icon,
    required String label,
    required VoidCallback onActivate,
  }) => Semantics(
    label: label,
    button: true,
    child: TvFocusable(
      focusNode: node,
      rimRadius: 10,
      onActivate: onActivate,
      child: Container(
        width: 48,
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: TvPalette.surfaceRaised,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: TvPalette.outline),
        ),
        child: Icon(icon, size: 20, color: TvPalette.onBackgroundMuted),
      ),
    ),
  );

  /// Settings preview: a single, TV-navigable layout density switch.
  ///
  /// The panel is scrollable so it never overflows on short viewports
  /// (the TV canvas is 540 logical pixels tall).
  Widget _buildSettingsPreview() {
    final bool privacy = ref.watch(authPrivacyProvider);
    final AsyncValue<CacheStats> cache = ref.watch(cacheStatsProvider);
    return _panel(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(TvSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              children: <Widget>[
                const Icon(Icons.tune, size: 24, color: TvPalette.primary),
                const SizedBox(width: TvSpacing.sm),
                Expanded(
                  child: Text(
                    t.mine.settings,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: TvPalette.onBackground,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: TvSpacing.xs),
            Text(
              t.mine.settingsHint,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: TvPalette.onBackgroundMuted,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: TvSpacing.lg),
            Text(
              _densityLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: TvPalette.onBackgroundMuted,
                fontSize: 15,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: TvSpacing.sm),
            ValueListenableBuilder<int>(
              valueListenable: TvLayoutSettings.gridColumns,
              builder: (BuildContext context, int columns, Widget? child) {
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        child: _buildDensityOption(
                          columns: TvLayoutSettings.looseColumns,
                          label: _looseLabel,
                          selected: columns == TvLayoutSettings.looseColumns,
                          focusNode: _densityLooseNode,
                        ),
                      ),
                      const SizedBox(width: TvSpacing.md),
                      Expanded(
                        child: _buildDensityOption(
                          columns: TvLayoutSettings.compactColumns,
                          label: _compactLabel,
                          selected: columns == TvLayoutSettings.compactColumns,
                          focusNode: _densityCompactNode,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: TvSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Icon(
                  Icons.info_outline,
                  size: 16,
                  color: TvPalette.onBackgroundMuted,
                ),
                const SizedBox(width: TvSpacing.xs),
                Expanded(
                  child: Text(
                    _densityNote,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: TvPalette.onBackgroundMuted,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: TvSpacing.lg),
            _settingsHeading(Icons.privacy_tip_outlined, _labels.privacyTitle),
            const SizedBox(height: TvSpacing.sm),
            _buildSettingRow(
              node: _privacyNode,
              icon: privacy
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              label: _labels.privacyTitle,
              hint: _labels.privacyHint,
              value: privacy ? _labels.privacyOn : _labels.privacyOff,
              onActivate: () =>
                  ref.read(authPrivacyProvider.notifier).set(!privacy),
            ),
            const SizedBox(height: TvSpacing.lg),
            _settingsHeading(Icons.storage_outlined, _labels.cacheTitle),
            const SizedBox(height: TvSpacing.sm),
            Text(
              _labels.cacheHint,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: TvPalette.onBackgroundMuted,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: TvSpacing.xs),
            Text(
              cache.maybeWhen(
                data: _cacheSummary,
                loading: () => t.common.loading,
                orElse: () => t.common.error,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: TvPalette.onBackground,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: TvSpacing.sm),
            Align(
              alignment: Alignment.centerLeft,
              child: _panelButton(
                node: _cacheClearNode,
                label: _clearingCache ? t.common.loading : _labels.clearCache,
                onActivate: _clearCache,
              ),
            ),
            if (ref.watch(authSessionProvider).isLogin) ...<Widget>[
              const SizedBox(height: TvSpacing.lg),
              _settingsHeading(Icons.swap_horiz, _labels.switchAccount),
              const SizedBox(height: TvSpacing.sm),
              if (_confirmSwitchAccount) ...<Widget>[
                Text(
                  _labels.switchAccountConfirmHint,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: TvPalette.onBackgroundMuted,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: TvSpacing.sm),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _panelButton(
                        node: _switchAccountConfirmNode,
                        label: _labels.confirm,
                        onActivate: _switchAccount,
                      ),
                    ),
                    const SizedBox(width: TvSpacing.md),
                    Expanded(
                      child: _panelButton(
                        node: _switchAccountCancelNode,
                        label: _labels.cancel,
                        onActivate: _cancelSwitchAccount,
                      ),
                    ),
                  ],
                ),
              ] else
                _buildSettingRow(
                  node: _switchAccountNode,
                  icon: Icons.logout,
                  label: _labels.switchAccount,
                  hint: _labels.switchAccountHint,
                  value: '',
                  onActivate: () =>
                      setState(() => _confirmSwitchAccount = true),
                ),
            ],
          ],
        ),
      ),
    );
  }

  /// One density choice: focus selects it, confirm also selects it.
  Widget _buildDensityOption({
    required int columns,
    required String label,
    required bool selected,
    required FocusNode focusNode,
  }) {
    return TvFocusable(
      focusNode: focusNode,
      onActivate: () => _applyDensity(columns),
      onFocusChanged: (bool focused) {
        if (focused) _applyDensity(columns);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(
          horizontal: TvSpacing.md,
          vertical: TvSpacing.md,
        ),
        decoration: BoxDecoration(
          color: selected ? TvPalette.surfaceRaised : TvPalette.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? TvPalette.primary : TvPalette.outline,
          ),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: selected ? TvPalette.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? TvPalette.primary : TvPalette.outline,
                ),
              ),
            ),
            const SizedBox(width: TvSpacing.sm),
            Expanded(
              child: Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected
                      ? TvPalette.onBackground
                      : TvPalette.onBackgroundMuted,
                  fontSize: 16,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Behaviour
  // ---------------------------------------------------------------------------

  /// Global gate for anything that needs an account.
  ///
  /// The sign-in page is a root route owned by the account package, so every
  /// caller — a like, a favourite, the account centre — gets the same flow and
  /// simply continues when it resolves `true`.
  Future<void> _requireSignIn() async {
    final bool ok = await ref
        .read(authControllerProvider)
        .ensureSignedIn(context);
    if (!mounted || !ok) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusPreview();
    });
  }

  /// Focuses the first target of the active preview pane.
  ///
  /// The pane changes shape (folder grid, folder contents, status placeholder,
  /// guest prompt), so the target is the first node that actually exists. The
  /// header refresh controls come after content and retry, but before the
  /// guest sign-in button, so a loading list still has a reachable action.
  void _focusPreview() {
    for (final FocusNode node in <FocusNode>[
      _gridFirstNode,
      _folderBackNode,
      _retryNode,
      _folderRefreshNode,
      _feedRefreshNode,
      _loginButtonNode,
      if (_selected == _settingsIndex) ...<FocusNode>[
        // Focus selects a density, so enter on the current value instead of
        // silently switching a compact layout back to loose.
        _densitySelectedNode,
        _densityOtherNode,
        _privacyNode,
        _cacheClearNode,
        _switchAccountNode,
        _switchAccountConfirmNode,
        _switchAccountCancelNode,
      ],
    ]) {
      if (node.context == null) continue;
      node.requestFocus();
      return;
    }
  }

  Future<void> _signOut() async {
    await ref.read(authSessionProvider.notifier).signOut();
    ref.invalidate(authPrivacyProvider);
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _settingsNode.requestFocus();
    });
  }

  /// Shared chrome for the right-hand preview panel.
  Widget _panel({required Widget child}) => Container(
    decoration: BoxDecoration(
      color: TvPalette.surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: TvPalette.outline),
    ),
    child: child,
  );

  void _applyDensity(int columns) {
    if (TvLayoutSettings.gridColumns.value == columns) return;
    TvLayoutSettings.gridColumns.value = columns;
  }

  /// Moving the remote only previews an entry.
  ///
  /// The sign-in gate hangs off [TvFocusable.onActivate], not off focus: a
  /// focus-driven gate reopened the QR page the moment a cancelled attempt
  /// handed focus back to the same entry, so 取消 could never be undone.
  void _select(int index) {
    if (_selected == index && _activeFolder == null) return;
    setState(() {
      _selected = index;
      _activeFolder = null;
    });
  }

  /// Confirms the rail entry: the account-library entries need a session, so
  /// they run the global gate first and continue into the pane when it clears.
  Future<void> _enter(int index) async {
    _select(index);
    if (index >= _settingsIndex) return;
    if (!ref.read(authControllerProvider).isLogin) await _requireSignIn();
  }

  void _openFolder(UserFolder folder) {
    setState(() => _activeFolder = folder);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _gridFirstNode.requestFocus();
    });
  }

  void _closeFolder() {
    if (_activeFolder == null) return;
    setState(() => _activeFolder = null);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _gridFirstNode.requestFocus();
    });
  }
}
