library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'providers/auth_providers.dart';
import 'providers/nav_stat_provider.dart';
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
  /// Index of the settings entry inside [_destinations].
  static const int _settingsIndex = 3;

  /// Fixed width of the left destination rail.
  static const double _railWidth = 300;

  static const double _avatarSize = 56;

  /// Height of one counter tile; keeps every stat target TV-friendly.
  static const double _statTileHeight = 48;

  /// Smallest tappable/focusable box the D-pad should ever have to land on.
  static const BoxConstraints _minTarget = BoxConstraints(minHeight: 48);

  int _selected = 0;

  /// Whether the QR panel currently covers the preview area.
  bool _loginOpen = false;

  final FocusNode _favoritesNode = FocusNode(debugLabel: 'TvMine-favorites');
  final FocusNode _watchLaterNode = FocusNode(debugLabel: 'TvMine-watchLater');
  final FocusNode _historyNode = FocusNode(debugLabel: 'TvMine-history');
  final FocusNode _settingsNode = FocusNode(debugLabel: 'TvMine-settings');
  final FocusNode _signOutNode = FocusNode(debugLabel: 'TvMine-signOut');
  final FocusNode _loginNode = FocusNode(debugLabel: 'TvMine-login');
  final FocusNode _loginButtonNode = FocusNode(
    debugLabel: 'TvMine-loginButton',
  );
  final FocusNode _statsNode = FocusNode(debugLabel: 'TvMine-stats');
  final FocusNode _refreshNode = FocusNode(debugLabel: 'TvMine-refreshQr');
  final FocusNode _backNode = FocusNode(debugLabel: 'TvMine-back');

  /// Caller-owned first cell of the right-hand grid; the rail entries hand
  /// focus to it directly instead of trusting D-pad geometry.
  final FocusNode _gridFirstNode = FocusNode(debugLabel: 'TvMine-gridFirst');
  final FocusNode _folderBackNode = FocusNode(debugLabel: 'TvMine-folderBack');
  final FocusNode _retryNode = FocusNode(debugLabel: 'TvMine-retry');

  /// Set while a favourites folder's videos are shown instead of the folder
  /// list. Back returns to the list before it returns to the rail.
  UserFolder? _activeFolder;

  @override
  void dispose() {
    _favoritesNode.dispose();
    _watchLaterNode.dispose();
    _historyNode.dispose();
    _settingsNode.dispose();
    _signOutNode.dispose();
    _loginNode.dispose();
    _loginButtonNode.dispose();
    _statsNode.dispose();
    _refreshNode.dispose();
    _backNode.dispose();
    _gridFirstNode.dispose();
    _folderBackNode.dispose();
    _retryNode.dispose();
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

  /// QR-flow labels that the shared slang catalog does not cover yet.
  _AccountLabels get _labels => _AccountLabels(_isEnglish);

  List<_MineEntry> get _destinations => <_MineEntry>[
    _MineEntry(
      icon: Icons.favorite_border,
      selectedIcon: Icons.favorite,
      label: _labels.favorites,
      hint: _labels.favoritesHint,
    ),
    _MineEntry(
      icon: Icons.watch_later_outlined,
      selectedIcon: Icons.watch_later,
      label: _labels.watchLater,
      hint: _labels.watchLaterHint,
    ),
    _MineEntry(
      icon: Icons.history,
      selectedIcon: Icons.history,
      label: _labels.history,
      hint: _labels.historyHint,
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
    final LoginQrState qrState = ref.watch(loginQrProvider);
    final List<_MineEntry> destinations = _destinations;

    // A successful poll flips the session; close the panel on the next frame
    // so the header and the settings view are already rebuilt underneath.
    if (_loginOpen && session.isLogin) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _finishLogin());
    }

    return TvBackScope(
      onBack: () {
        if (_loginOpen) {
          _closeLogin();
          return true;
        }
        if (_selected == 0 && _activeFolder != null) {
          _closeFolder();
          return true;
        }
        return false;
      },
      child: FocusTraversalGroup(
        child: DecoratedBox(
          decoration: const BoxDecoration(color: TvPalette.background),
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
                      SizedBox(
                        width: _railWidth,
                        child: _buildEntries(session),
                      ),
                      const SizedBox(width: TvSpacing.md),
                      Expanded(child: _buildPreview(destinations, qrState)),
                    ],
                  ),
                ),
              ],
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
                style: const TextStyle(
                  color: TvPalette.onBackground,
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
            onActivate: _openLogin,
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
    if (session.isLogin) return circle;

    return TvFocusable(
      focusNode: _loginNode,
      onActivate: _openLogin,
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

  // ---------------------------------------------------------------------------
  // Left rail
  // ---------------------------------------------------------------------------

  Widget _buildEntries(AuthSession session) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      for (int i = 0; i < _destinations.length; i++) _buildEntry(i),
      if (session.isLogin) _buildSignOutEntry(),
    ],
  );

  FocusNode _nodeForDestination(int index) => switch (index) {
    0 => _favoritesNode,
    1 => _watchLaterNode,
    2 => _historyNode,
    _ => _settingsNode,
  };

  Widget _buildEntry(int index) {
    final _MineEntry entry = _destinations[index];
    final bool selected = _selected == index;

    return Padding(
      padding: const EdgeInsets.only(bottom: TvSpacing.sm),
      child: TvFocusable(
        focusNode: _nodeForDestination(index),
        onActivate: () => _select(index),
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

  Widget _buildPreview(List<_MineEntry> destinations, LoginQrState qrState) {
    if (_loginOpen) {
      return _buildLoginPanel(qrState);
    }
    if (_selected == _settingsIndex) {
      return _buildSettingsPreview();
    }
    return _buildLibraryPreview(destinations[_selected]);
  }

  /// Real account-library content: favourites, watch later and history.
  ///
  /// Guests get a focusable sign-in target instead of a fake list; a failed
  /// request gets a retry target instead of offline samples.
  Widget _buildLibraryPreview(_MineEntry entry) {
    final AuthSession session = ref.watch(authSessionProvider);
    if (!session.isLogin) return _buildSignInPrompt(entry);
    if (_selected == 0 && _activeFolder == null) {
      return _buildFoldersPreview();
    }
    final UserFeedKey key = switch (_selected) {
      0 => (kind: UserFeedKind.favorites, id: _activeFolder?.id ?? 0),
      1 => (kind: UserFeedKind.watchLater, id: 0),
      _ => (kind: UserFeedKind.history, id: 0),
    };
    return _buildVideoFeedPreview(entry, key);
  }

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
            onActivate: _openLogin,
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
            if (_activeFolder != null)
              Row(
                children: <Widget>[
                  _panelButton(
                    node: _folderBackNode,
                    label: _labels.backToFolders,
                    onActivate: _closeFolder,
                  ),
                  const SizedBox(width: TvSpacing.sm),
                  Expanded(
                    child: Text(
                      _activeFolder!.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: TvPalette.onBackgroundMuted,
                        fontSize: 15,
                      ),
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
          onItemFocused: (int index) {
            if (index >= feed.items.length - 3 && feed.hasMore) {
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

  /// Settings preview: a single, TV-navigable layout density switch.
  ///
  /// The panel is scrollable so it never overflows on short viewports
  /// (the TV canvas is 540 logical pixels tall).
  Widget _buildSettingsPreview() => _panel(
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
                      ),
                    ),
                    const SizedBox(width: TvSpacing.md),
                    Expanded(
                      child: _buildDensityOption(
                        columns: TvLayoutSettings.compactColumns,
                        label: _compactLabel,
                        selected: columns == TvLayoutSettings.compactColumns,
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
        ],
      ),
    ),
  );

  /// One density choice: focus selects it, confirm also selects it.
  Widget _buildDensityOption({
    required int columns,
    required String label,
    required bool selected,
  }) {
    return TvFocusable(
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
  // QR sign-in panel
  // ---------------------------------------------------------------------------

  Widget _buildLoginPanel(LoginQrState qrState) => _panel(
    child: Padding(
      padding: const EdgeInsets.all(TvSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _buildQrTile(qrState),
          const SizedBox(width: TvSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _labels.loginTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: TvPalette.onBackground,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: TvSpacing.xs),
                Text(
                  _labels.loginHint,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: TvPalette.onBackgroundMuted,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: TvSpacing.md),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: _buildStatusLine(qrState),
                  ),
                ),
                const SizedBox(height: TvSpacing.md),
                // Wrap, not Row: the two min-width buttons can be a hair wider
                // than a short panel, and a 0.1px row overflow turns into a
                // visible debug stripe on the TV.
                Wrap(
                  spacing: TvSpacing.md,
                  runSpacing: TvSpacing.sm,
                  children: <Widget>[
                    _buildPanelButton(
                      node: _refreshNode,
                      label: _labels.refresh,
                      onActivate: () => unawaited(
                        ref.read(loginQrProvider.notifier).refresh(),
                      ),
                    ),
                    _buildPanelButton(
                      node: _backNode,
                      label: _labels.back,
                      onActivate: _closeLogin,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  /// White QR tile; keeps a stable size while the handshake is loading or
  /// when the code expired (the code itself is dimmed behind a badge).
  Widget _buildQrTile(LoginQrState qrState) {
    final LoginQrData? qr = qrState.qr;
    final bool expired = qrState.status == LoginQrStatus.expired;
    return Container(
      width: 208,
      height: 208,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: qr == null
          ? Center(
              child: qrState.status == LoginQrStatus.loading
                  ? const SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(strokeWidth: 3),
                    )
                  : const Icon(
                      Icons.qr_code_2,
                      size: 96,
                      color: TvPalette.outline,
                    ),
            )
          : Stack(
              fit: StackFit.expand,
              children: <Widget>[
                Opacity(
                  opacity: expired ? 0.2 : 1,
                  child: QrImageView(
                    data: qr.url,
                    size: 192,
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.all(8),
                  ),
                ),
                if (expired)
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: TvSpacing.md,
                        vertical: TvSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: TvPalette.surfaceRaised,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _labels.expiredShort,
                        style: const TextStyle(
                          color: TvPalette.onBackground,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildStatusLine(LoginQrState qrState) {
    final (
      IconData icon,
      Color color,
      String message,
    ) = switch (qrState.status) {
      LoginQrStatus.idle || LoginQrStatus.loading => (
        Icons.hourglass_top,
        TvPalette.onBackgroundMuted,
        t.common.loading,
      ),
      LoginQrStatus.ready => (
        Icons.qr_code_scanner,
        TvPalette.secondary,
        _labels.waiting,
      ),
      LoginQrStatus.scanned => (
        Icons.phonelink_ring,
        TvPalette.primary,
        _labels.scanned,
      ),
      LoginQrStatus.expired => (
        Icons.timer_off_outlined,
        TvPalette.error,
        _labels.expired,
      ),
      LoginQrStatus.failed => (
        Icons.error_outline,
        TvPalette.error,
        _labels.failed,
      ),
    };

    return Row(
      children: <Widget>[
        Icon(icon, size: 22, color: color),
        const SizedBox(width: TvSpacing.sm),
        Expanded(
          child: Text(
            message,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: color, fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildPanelButton({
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
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );

  // ---------------------------------------------------------------------------
  // Behaviour
  // ---------------------------------------------------------------------------

  void _openLogin() {
    if (_loginOpen) return;
    setState(() => _loginOpen = true);
    unawaited(ref.read(loginQrProvider.notifier).start());
    // Focus can only be moved after the panel exists in the tree.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _refreshNode.requestFocus();
    });
  }

  void _closeLogin() {
    ref.read(loginQrProvider.notifier).cancel();
    if (_loginOpen) {
      setState(() => _loginOpen = false);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // The login button only exists while signed out.
      if (ref.read(authSessionProvider).isLogin) {
        _focusPreview();
      } else {
        _loginNode.requestFocus();
      }
    });
  }

  void _finishLogin() {
    if (!mounted || !_loginOpen) return;
    // Stay on the destination the user opened the panel from: after signing in
    // from 收藏 the folders are already there, so jumping to 设置 would hide
    // the very content the login was for.
    setState(() => _loginOpen = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusPreview();
    });
  }

  /// Focuses the first target of the active preview pane.
  ///
  /// Falls back to the account entry when the pane currently shows a status
  /// placeholder (loading / empty / error), whose only target is the rail.
  void _focusPreview() {
    final bool hasGrid = _gridFirstNode.context != null;
    (hasGrid ? _gridFirstNode : _settingsNode).requestFocus();
  }

  Future<void> _signOut() async {
    await ref.read(authSessionProvider.notifier).signOut();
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

  void _select(int index) {
    if (_selected == index && _activeFolder == null) return;
    setState(() {
      _selected = index;
      _activeFolder = null;
    });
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

/// QR-flow labels missing from the shared slang catalog, kept locale-aware
/// instead of touching core translations.
class _AccountLabels {
  const _AccountLabels(this.zh);

  final bool zh;

  String get account => zh ? '我的账号' : 'My account';
  String get loginTitle => zh ? '扫码登录' : 'Scan to sign in';
  String get loginHint =>
      zh ? '使用「哔哩哔哩」手机客户端扫描二维码' : 'Scan the code with the Bilibili app';
  String get waiting => zh ? '等待扫码' : 'Waiting for your scan';
  String get scanned => zh ? '已扫码，请在手机上确认' : 'Scanned — confirm on your phone';
  String get expired => zh ? '二维码已失效，请刷新' : 'QR code expired — refresh it';
  String get expiredShort => zh ? '已失效' : 'Expired';
  String get failed => zh ? '登录失败，请重试' : 'Sign-in failed — try again';
  String get refresh => zh ? '刷新二维码' : 'Refresh QR code';
  String get back => zh ? '返回' : 'Back';
  String get signOut => zh ? '退出登录' : 'Sign out';
  String get tapToLogin => zh ? '点击登录' : 'Sign in';
  String get following => zh ? '关注' : 'Following';
  String get follower => zh ? '粉丝' : 'Fans';
  String get experience => zh ? '经验' : 'Experience';
  String get coins => zh ? '硬币' : 'Coins';
  String get vip => zh ? '大会员' : 'VIP';
  String get refreshStats => zh ? '刷新' : 'Refresh';
  String get favorites => zh ? '我的收藏' : 'Favourites';
  String get favoritesHint => zh ? '收藏夹与视频' : 'Folders and videos';
  String get watchLater => zh ? '稍后再看' : 'Watch later';
  String get watchLaterHint => zh ? '稍后再看列表' : 'Your watch-later list';
  String get history => zh ? '观看历史' : 'History';
  String get historyHint => zh ? '最近观看的视频' : 'Recently watched videos';
  String get libraryLoginHint => zh ? '登录后查看' : 'Sign in to see your list';
  String get noFolders => zh ? '还没有收藏夹' : 'No folders yet';
  String get videos => zh ? '个视频' : 'videos';
  String get backToFolders => zh ? '返回收藏夹' : 'Folders';
}
