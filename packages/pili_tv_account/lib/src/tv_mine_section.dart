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
  const TvMineSection({super.key});

  @override
  ConsumerState<TvMineSection> createState() => _TvMineSectionState();
}

class _TvMineSectionState extends ConsumerState<TvMineSection> {
  /// Index of the settings entry inside [_destinations].
  static const int _settingsIndex = 1;

  /// Fixed width of the left destination rail.
  static const double _railWidth = 300;

  static const double _avatarSize = 56;

  int _selected = 0;

  /// Whether the QR panel currently covers the preview area.
  bool _loginOpen = false;

  final FocusNode _dynamicNode = FocusNode(debugLabel: 'TvMine-dynamic');
  final FocusNode _settingsNode = FocusNode(debugLabel: 'TvMine-settings');
  final FocusNode _signOutNode = FocusNode(debugLabel: 'TvMine-signOut');
  final FocusNode _loginNode = FocusNode(debugLabel: 'TvMine-login');
  final FocusNode _refreshNode = FocusNode(debugLabel: 'TvMine-refreshQr');
  final FocusNode _backNode = FocusNode(debugLabel: 'TvMine-back');

  @override
  void dispose() {
    _dynamicNode.dispose();
    _settingsNode.dispose();
    _signOutNode.dispose();
    _loginNode.dispose();
    _refreshNode.dispose();
    _backNode.dispose();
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
      icon: Icons.playlist_play_outlined,
      selectedIcon: Icons.playlist_play,
      label: t.mine.dynamic,
      hint: t.mine.dynamicHint,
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

    return FocusTraversalGroup(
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
                _buildLevelBadge(session.level)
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
            focusNode: _loginNode,
            onActivate: _openLogin,
            child: Container(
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

  Widget _buildAvatar(AuthSession session) {
    final bool hasFace = session.isLogin && session.face.trim().isNotEmpty;
    return Container(
      width: _avatarSize,
      height: _avatarSize,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: TvPalette.surfaceRaised,
        shape: BoxShape.circle,
        border: Border.all(color: TvPalette.outline),
      ),
      child: hasFace
          ? TvNetworkImage(session.face)
          : const Icon(
              Icons.person_outline,
              size: 30,
              color: TvPalette.onBackgroundMuted,
            ),
    );
  }

  Widget _buildLevelBadge(int level) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: TvSpacing.sm,
      vertical: 2,
    ),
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

  Widget _buildEntry(int index) {
    final _MineEntry entry = _destinations[index];
    final bool selected = _selected == index;

    return Padding(
      padding: const EdgeInsets.only(bottom: TvSpacing.sm),
      child: TvFocusable(
        focusNode: index == 0 ? _dynamicNode : _settingsNode,
        onActivate: () => _select(index),
        onFocusChanged: (bool focused) {
          if (focused) _select(index);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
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
            const Icon(
              Icons.logout_rounded,
              size: 22,
              color: TvPalette.error,
            ),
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
    return _buildPlaceholderPreview(destinations[_selected]);
  }

  /// Placeholder preview kept for entries that have no real content yet.
  Widget _buildPlaceholderPreview(_MineEntry entry) => _panel(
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
            entry.hint,
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: TvSpacing.md),
          Text(
            t.placeholder.title,
            style: const TextStyle(
              color: TvPalette.onBackgroundMuted,
              fontSize: 14,
            ),
          ),
        ],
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
                Row(
                  children: <Widget>[
                    _buildPanelButton(
                      node: _refreshNode,
                      label: _labels.refresh,
                      onActivate: () =>
                          unawaited(ref.read(loginQrProvider.notifier).refresh()),
                    ),
                    const SizedBox(width: TvSpacing.md),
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
    final (IconData icon, Color color, String message) = switch (qrState.status) {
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
      setState(() {
        _loginOpen = false;
        _selected = _settingsIndex;
      });
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // The login button only exists while signed out.
      final FocusNode target = ref.read(authSessionProvider).isLogin
          ? _settingsNode
          : _loginNode;
      target.requestFocus();
    });
  }

  void _finishLogin() {
    if (!mounted || !_loginOpen) return;
    setState(() {
      _loginOpen = false;
      _selected = _settingsIndex;
    });
    _settingsNode.requestFocus();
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
    if (_selected == index) return;
    setState(() => _selected = index);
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
}
