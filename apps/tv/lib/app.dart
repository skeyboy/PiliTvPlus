import 'app.gr.dart';

import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_detail/pili_tv_detail.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_home/pili_tv_home.dart';
import 'package:pili_tv_shell/pili_tv_shell.dart';

import 'src/section_pages.dart';

/// Root router aggregates route tables exported by each feature module.
///
/// The shell hosts one nested router whose children are the sidebar
/// destinations, so the content pane is a real route instead of an index into
/// a stack of widgets.
@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => <AutoRoute>[
    AutoRoute(
      path: '/',
      page: TvShellRoute.page,
      initial: true,
      children: <AutoRoute>[
        AutoRoute(path: 'home', page: TvHomeFeedRoute.page, initial: true),
        AutoRoute(path: 'category/:rid', page: TvCategoryFeedRoute.page),
        AutoRoute(path: 'mine', page: TvMineRoute.page),
      ],
    ),
    AutoRoute(path: '/coming-soon', page: PlaceholderRoute.page),
    ...homeRoutes,
    ...detailRoutes,
  ];
}

class PiliTvApp extends StatefulWidget {
  const PiliTvApp({super.key});

  @override
  State<PiliTvApp> createState() => _PiliTvAppState();
}

class _PiliTvAppState extends State<PiliTvApp> {
  final AppRouter _router = AppRouter();

  @override
  Widget build(BuildContext context) {
    return TvBackDispatcher(
      child: TvEnvironment(
        child: MaterialApp.router(
          title: 'PiliTvPlus',
          theme: AppTheme.tv(),
          locale: TranslationProvider.of(context).flutterLocale,
          supportedLocales: AppLocaleUtils.supportedLocales,
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          debugShowCheckedModeBanner: false,
          routerConfig: _router.config(),
        ),
      ),
    );
  }
}

/// A sidebar destination: one region id plus its rail artwork.
class _CategoryEntry {
  const _CategoryEntry({
    required this.rid,
    required this.icon,
    required this.selectedIcon,
  });

  final int rid;
  final IconData icon;
  final IconData selectedIcon;
}

/// Shell host: owns the nested router, mirrors its destination into the
/// sidebar highlight and moves focus between the two panes.
@RoutePage()
class TvShellPage extends StatefulWidget {
  const TvShellPage({super.key});

  @override
  State<TvShellPage> createState() => _TvShellPageState();
}

class _TvShellPageState extends State<TvShellPage> {
  /// Rail entries above the pinned account destination, in route order.
  static const List<_CategoryEntry> _categories = <_CategoryEntry>[
    _CategoryEntry(
      rid: 13,
      icon: Icons.auto_awesome_outlined,
      selectedIcon: Icons.auto_awesome,
    ),
    _CategoryEntry(
      rid: 168,
      icon: Icons.local_fire_department_outlined,
      selectedIcon: Icons.local_fire_department,
    ),
    _CategoryEntry(
      rid: 1,
      icon: Icons.animation_outlined,
      selectedIcon: Icons.animation,
    ),
    _CategoryEntry(
      rid: 23,
      icon: Icons.movie_outlined,
      selectedIcon: Icons.movie,
    ),
    _CategoryEntry(rid: 11, icon: Icons.live_tv_outlined, selectedIcon: Icons.live_tv),
    _CategoryEntry(rid: 177, icon: Icons.public_outlined, selectedIcon: Icons.public),
    _CategoryEntry(
      rid: 4,
      icon: Icons.sports_esports_outlined,
      selectedIcon: Icons.sports_esports,
    ),
    _CategoryEntry(rid: 36, icon: Icons.school_outlined, selectedIcon: Icons.school),
  ];

  /// Focus settles for this long before the pane is swapped, so holding the
  /// D-pad down the rail does not build (and fetch) every destination it
  /// passes through.
  static const Duration _switchDebounce = Duration(milliseconds: 110);

  final GlobalKey<TvShellState> _shellKey = GlobalKey<TvShellState>();
  final GlobalKey<AutoRouterState> _routerKey = GlobalKey<AutoRouterState>();

  Timer? _switchTimer;
  int _selected = 0;

  @override
  void dispose() {
    _switchTimer?.cancel();
    super.dispose();
  }

  /// Destination order: home, the region feeds, then the account centre.
  List<PageRouteInfo> get _destinations => <PageRouteInfo>[
    const TvHomeFeedRoute(),
    for (final _CategoryEntry entry in _categories)
      TvCategoryFeedRoute(rid: entry.rid),
    const TvMineRoute(),
  ];

  void _showSearchHint() {
    final ScaffoldMessengerState? messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(Translations.of(context).common.search),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Rail focus moved: highlight immediately, swap the pane once it settles.
  void _select(int index) {
    if (index == _selected) return;
    setState(() => _selected = index);
    _shellKey.currentState?.clearBackdrop();
    _switchTimer?.cancel();
    _switchTimer = Timer(_switchDebounce, () => _navigate(index));
  }

  /// Rail entry confirmed: swap the pane right away and give it the remote.
  void _activate(int index) {
    _switchTimer?.cancel();
    if (index == _selected) {
      _shellKey.currentState?.focusContentPane();
      return;
    }
    setState(() => _selected = index);
    _shellKey.currentState?.clearBackdrop();
    _navigate(index, enterContent: true);
  }

  Future<void> _navigate(int index, {bool enterContent = false}) async {
    final List<PageRouteInfo> destinations = _destinations;
    if (index < 0 || index >= destinations.length) return;
    if (!mounted || index != _selected) return;
    final StackRouter? router = _routerKey.currentState?.controller;
    if (router == null) return;
    await router.replaceAll(<PageRouteInfo>[destinations[index]]);
    if (!mounted || index != _selected) return;
    if (enterContent) {
      _shellKey.currentState?.focusContentPane();
    } else {
      _shellKey.currentState?.focusSidebar(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Translations t = Translations.of(context);
    return TvShell(
      key: _shellKey,
      sections: <TvShellSection>[
        TvShellSection(
          label: t.nav.home,
          icon: Icons.home_outlined,
          selectedIcon: Icons.home,
        ),
        for (final _CategoryEntry entry in _categories)
          TvShellSection(
            label: categoryLabel(t, entry.rid),
            icon: entry.icon,
            selectedIcon: entry.selectedIcon,
          ),
        TvShellSection(
          label: t.mine.title,
          icon: Icons.person_outline,
          selectedIcon: Icons.person,
        ),
      ],
      selectedIndex: _selected,
      onSelect: _select,
      onActivate: _activate,
      searchHint: t.common.search,
      onSearchActivated: _showSearchHint,
      content: AutoRouter(key: _routerKey),
    );
  }
}

@RoutePage()
class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Translations t = Translations.of(context);
    return DecoratedBox(
      decoration: const BoxDecoration(color: TvPalette.background),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(
              Icons.construction_outlined,
              size: 64,
              color: TvPalette.outline,
            ),
            const SizedBox(height: TvSpacing.md),
            Text(
              t.placeholder.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: TvSpacing.sm),
            Text(
              t.placeholder.description,
              style: const TextStyle(
                color: TvPalette.onBackgroundMuted,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
