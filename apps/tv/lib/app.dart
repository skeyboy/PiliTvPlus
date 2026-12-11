import 'app.gr.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_detail/pili_tv_detail.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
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

  /// Guards against scheduling one clamp callback per rebuild while the
  /// provider list is shrinking.
  bool _clampScheduled = false;

  final GlobalKey<TvShellState> _shellKey = GlobalKey<TvShellState>();
  final GlobalKey<AutoTabsRouterState> _tabsKey =
      GlobalKey<AutoTabsRouterState>();

  /// Destination order: home, the region feeds, then the account centre.
  /// Built from the very same list that builds the sidebar sections.
  List<PageRouteInfo> _destinations(List<CategorySection> sections) =>
      <PageRouteInfo>[
        const TvHomeFeedRoute(),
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

  /// Provider data can shrink. auto_route's `replaceAll` indexes the previous
  /// stack by the current active index, so clamp before the shorter route list
  /// reaches [AutoTabsRouter]; keep rendering the previous list until then.
  List<CategorySection> _visibleSections(List<CategorySection> providerSections) {
    final TabsRouter? tabsRouter = _tabsKey.currentState?.controller;
    final int count = providerSections.length + 2;
    if (tabsRouter == null || tabsRouter.activeIndex < count || count <= 1) {
      _clampScheduled = false;
      _categorySections = providerSections;
      return providerSections;
    }
    if (!_clampScheduled) {
      _clampScheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _clampScheduled = false;
        final TabsRouter? router = _tabsKey.currentState?.controller;
        final List<CategorySection> current = dedupeCategorySections(
          ref.read(categorySectionsProvider).value ??
              const <CategorySection>[],
        );
        final int target = current.length + 1; // last tab index
        if (router != null &&
            router.activeIndex > target &&
            target >= 0 &&
            target < router.pageCount) {
          router.setActiveIndex(target);
        }
        setState(() {});
      });
    }
    return _categorySections;
  }

  @override
  Widget build(BuildContext context) {
    final Translations t = Translations.of(context);
    final List<CategorySection> sections = _visibleSections(
      dedupeCategorySections(
        ref.watch(categorySectionsProvider).value ?? const <CategorySection>[],
      ),
    );

    // Official tab navigation: the router owns the active destination and
    // keeps every offstage tab alive; no replaceAll/index state of our own.
    return AutoTabsRouter(
      key: _tabsKey,
      routes: _destinations(sections),
      homeIndex: 0,
      duration: Duration.zero,
      builder: (BuildContext context, Widget child) => _TabsShellView(
        sections: _sections(t, sections),
        content: child,
        shellKey: _shellKey,
        onSearchActivated: _showSearchHint,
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
  });

  final List<TvShellSection> sections;
  final Widget content;
  final GlobalKey<TvShellState> shellKey;
  final VoidCallback onSearchActivated;

  @override
  Widget build(BuildContext context) {
    final TabsRouter tabsRouter = AutoTabsRouter.of(context, watch: true);
    final int count = sections.length;
    final int activeIndex = tabsRouter.activeIndex.clamp(0, count - 1);

    void select(int index) {
      if (index < 0 || index >= count) return;
      shellKey.currentState?.clearBackdrop();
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
