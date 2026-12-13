import 'app.gr.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_detail/pili_tv_detail.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_home/pili_tv_home.dart';
import 'package:pili_tv_shell/pili_tv_shell.dart';

import 'src/section_pages.dart';
import 'src/shell_destination.dart';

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
        // Home owns a second nested router for its four feeds.
        ...homeRoutes,
        AutoRoute(path: 'category/:rid', page: TvCategoryFeedRoute.page),
        AutoRoute(path: 'mine', page: TvMineRoute.page),
      ],
    ),
    // Detail is a root route on purpose: no sidebar stays mounted next to it.
    ...detailRoutes,
    AutoRoute(path: '/coming-soon', page: PlaceholderRoute.page),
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

/// Rail artwork for a region id. Unknown regions use a generic video icon.
({IconData icon, IconData selectedIcon}) _categoryIcons(int rid) =>
    switch (rid) {
      13 => (
        icon: Icons.auto_awesome_outlined,
        selectedIcon: Icons.auto_awesome,
      ),
      168 => (
        icon: Icons.local_fire_department_outlined,
        selectedIcon: Icons.local_fire_department,
      ),
      1 => (icon: Icons.animation_outlined, selectedIcon: Icons.animation),
      129 => (icon: Icons.music_note_outlined, selectedIcon: Icons.music_note),
      3 => (icon: Icons.library_music_outlined, selectedIcon: Icons.library_music),
      155 => (icon: Icons.checkroom_outlined, selectedIcon: Icons.checkroom),
      202 => (icon: Icons.newspaper_outlined, selectedIcon: Icons.newspaper),
      5 => (
        icon: Icons.theater_comedy_outlined,
        selectedIcon: Icons.theater_comedy,
      ),
      211 => (icon: Icons.ramen_dining_outlined, selectedIcon: Icons.ramen_dining),
      160 => (icon: Icons.local_cafe_outlined, selectedIcon: Icons.local_cafe),
      119 => (icon: Icons.graphic_eq_outlined, selectedIcon: Icons.graphic_eq),
      181 => (icon: Icons.theaters_outlined, selectedIcon: Icons.theaters),
      23 => (icon: Icons.movie_outlined, selectedIcon: Icons.movie),
      11 => (icon: Icons.live_tv_outlined, selectedIcon: Icons.live_tv),
      177 => (icon: Icons.public_outlined, selectedIcon: Icons.public),
      4 => (
        icon: Icons.sports_esports_outlined,
        selectedIcon: Icons.sports_esports,
      ),
      36 => (icon: Icons.school_outlined, selectedIcon: Icons.school),
      _ => (
        icon: Icons.video_collection_outlined,
        selectedIcon: Icons.video_collection_outlined,
      ),
    };

/// Shell host: owns the nested router, mirrors its destination into the
/// sidebar highlight and moves focus between the two panes.
@RoutePage()
class TvShellPage extends ConsumerStatefulWidget {
  const TvShellPage({super.key});

  @override
  ConsumerState<TvShellPage> createState() => _TvShellPageState();
}

class _TvShellPageState extends ConsumerState<TvShellPage> {
  /// Last region list handed to [AutoTabsRouter]; also the source of the rail.
  List<CategorySection> _categorySections = const <CategorySection>[];

  /// Identity of the active shell destination, independent of list position.
  ShellDestination _activeDestination = (kind: 'home', rid: null);

  /// rid fingerprint of [_categorySections]. A change rebuilds the tab router
  /// with a remapped `homeIndex`, so `replaceAll` never sees a stale index.
  String _sectionKey = '';

  final GlobalKey<TvShellState> _shellKey = GlobalKey<TvShellState>();
  GlobalKey<AutoTabsRouterState> _tabsKey = GlobalKey<AutoTabsRouterState>();

  /// Destination order: home, the region feeds, then the account centre.
  /// Built from the very same list that builds the sidebar sections.
  List<PageRouteInfo> _destinations(List<CategorySection> sections) =>
      <PageRouteInfo>[
        const TvHomeRoute(),
        for (final CategorySection section in sections)
          TvCategoryFeedRoute(rid: section.rid),
        const TvMineRoute(),
      ];

  List<TvShellSection> _sections(
    Translations t,
    List<CategorySection> sections,
  ) => <TvShellSection>[
    TvShellSection(
      label: t.nav.home,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
    ),
    for (final CategorySection section in sections)
      TvShellSection(
        label: categoryLabel(t, section.rid, name: section.name),
        icon: _categoryIcons(section.rid).icon,
        selectedIcon: _categoryIcons(section.rid).selectedIcon,
      ),
    TvShellSection(
      label: t.mine.title,
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
    ),
  ];

  void _showSearchHint() {
    final ScaffoldMessengerState? messenger = ScaffoldMessenger.maybeOf(
      context,
    );
    if (messenger == null) return;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(Translations.of(context).common.search),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Remembers which destination the user is on, then applies the new list.
  ///
  /// `AutoTabsRouter.replaceAll` receives the previous active index, so a
  /// shorter or reordered region list can otherwise leave the sidebar and the
  /// content pane disagreeing. Re-keying the router and passing a remapped
  /// `homeIndex` avoids that class of bug entirely.
  List<CategorySection> _resolveSections(List<CategorySection> providerSections) {
    final String nextKey = sectionKeyOf(providerSections);
    if (nextKey != _sectionKey) {
      final TabsRouter? tabsRouter = _tabsKey.currentState?.controller;
      if (tabsRouter != null && _categorySections.isNotEmpty) {
        _activeDestination = destinationAt(
          tabsRouter.activeIndex,
          _categorySections,
        );
      }
      _sectionKey = nextKey;
      // Force a fresh nested router on the next frame; its initial tab is
      // chosen from the identity-based index computed in build().
      _tabsKey = GlobalKey<AutoTabsRouterState>();
    }
    _categorySections = providerSections;
    return providerSections;
  }

  /// Called whenever the rail changes destination, before `setActiveIndex`.
  void _noteActive(int index) =>
      _activeDestination = destinationAt(index, _categorySections);

  @override
  Widget build(BuildContext context) {
    final Translations t = Translations.of(context);
    final List<CategorySection> sections = _resolveSections(
      dedupeCategorySections(
        ref.watch(categorySectionsProvider).value ?? const <CategorySection>[],
      ),
    );

    // Official tab navigation: the router owns the active destination and
    // keeps every offstage tab alive. When the region list changes, a new key
    // plus remapped `homeIndex` keeps identity and index in sync.
    return AutoTabsRouter(
      key: _tabsKey,
      routes: _destinations(sections),
      homeIndex: indexFor(_activeDestination, sections).clamp(
        0,
        sections.length + 1,
      ),
      lazyLoad: true,
      duration: Duration.zero,
      builder: (BuildContext context, Widget child) => _TabsShellView(
        sections: _sections(t, sections),
        content: child,
        shellKey: _shellKey,
        onSearchActivated: _showSearchHint,
        onActiveChanged: _noteActive,
      ),
    );
  }
}

/// Bridges the scoped [TabsRouter] to the TV rail and its focus panes.
class _TabsShellView extends StatelessWidget {
  const _TabsShellView({
    required this.sections,
    required this.content,
    required this.shellKey,
    required this.onSearchActivated,
    required this.onActiveChanged,
  });

  final List<TvShellSection> sections;
  final Widget content;
  final GlobalKey<TvShellState> shellKey;
  final VoidCallback onSearchActivated;
  final ValueChanged<int> onActiveChanged;

  @override
  Widget build(BuildContext context) {
    final TabsRouter tabsRouter = AutoTabsRouter.of(context, watch: true);
    final int count = sections.length;
    final int activeIndex = tabsRouter.activeIndex.clamp(0, count - 1);

    void select(int index) {
      if (index < 0 || index >= count) return;
      shellKey.currentState?.clearBackdrop();
      onActiveChanged(index);
      tabsRouter.setActiveIndex(index);
    }

    return TvShell(
      sections: sections,
      selectedIndex: activeIndex,
      onSelect: select,
      onActivate: (int index) {
        select(index);
        shellKey.currentState?.focusContentPane();
      },
      searchHint: Translations.of(context).common.search,
      onSearchActivated: onSearchActivated,
      content: content,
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
