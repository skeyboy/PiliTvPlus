import 'app.gr.dart';

import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_account/pili_tv_account.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_detail/pili_tv_detail.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_home/pili_tv_home.dart';
import 'package:pili_tv_shell/pili_tv_shell.dart';
import 'package:pili_tv_update/pili_tv_update.dart';

import 'src/section_pages.dart';
import 'src/shell_destination.dart';
import 'src/shell_switch.dart';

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
      ],
    ),
    // The account centre is a page of its own, not a shell tab: selecting
    // "我的" covers the shell instead of replacing the content pane, so it keeps
    // its own back stack and never leaves a region half-highlighted.
    AutoRoute(path: '/mine', page: TvMineRoute.page),
    // Global QR sign-in. Pushed by `AuthController.ensureSignedIn`, i.e. by any
    // action that needs an account.
    ...authRoutes,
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

  /// Root Back is handled once at the app boundary: pages keep their own
  /// TvBackScope for nested UI, and only an unhandled Back reaches here.
  ///
  /// The dispatcher lives above MaterialApp, so its own context has no
  /// MaterialLocalizations or Navigator. Dialogs must be opened through the
  /// router's navigator context instead.
  bool _exitDialogOpen = false;

  Future<void> _confirmExit() async {
    final BuildContext? dialogContext = _router.navigatorKey.currentContext;
    if (_exitDialogOpen || !mounted || dialogContext == null) return;
    _exitDialogOpen = true;
    try {
      if (await showExitConfirmation(dialogContext) && mounted) {
        await SystemNavigator.pop();
      }
    } finally {
      _exitDialogOpen = false;
    }
  }

  /// First root Back is swallowed by the dispatcher; tell the viewer why the
  /// second one will open the confirmation.
  void _hintExitByBack() {
    final BuildContext? context = _router.navigatorKey.currentContext;
    if (!mounted || context == null) return;
    final ScaffoldMessengerState? messenger = ScaffoldMessenger.maybeOf(
      context,
    );
    if (messenger == null) return;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(Translations.of(context).common.exitBackHint),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TvBackDispatcher(
      onExitRequest: _confirmExit,
      onFirstBack: _hintExitByBack,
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
({IconData icon, IconData selectedIcon}) _categoryIcons(
  int rid,
) => switch (rid) {
  13 => (icon: Icons.auto_awesome_outlined, selectedIcon: Icons.auto_awesome),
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

  /// The prompt is offered once per app run; dismissing it never re-opens it.
  bool _updatePromptShown = false;

  @override
  void initState() {
    super.initState();
    // Silent, throttled check. The shell is the initial route, so its context
    // is a safe place to show the resulting dialog.
    unawaited(ref.read(updateControllerProvider.notifier).checkOnStartup());
  }

  /// Presents the update prompt on the first frame where a release is known.
  ///
  /// Two entry points are needed: the check may finish before this widget is
  /// built (first branch), or while it is already mounted (the listener).
  void _maybeOfferUpdate(UpdateState state) {
    if (_updatePromptShown ||
        state.phase != UpdatePhase.available ||
        state.release == null) {
      return;
    }
    _updatePromptShown = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(showUpdateDialog(context));
    });
  }

  /// Destination order: home then the region feeds.
  ///
  /// The account centre is **not** a tab: it is pushed as its own page (see
  /// [AppRouter]), so the rail keeps one fewer destination than it shows.
  List<PageRouteInfo> _destinations(List<CategorySection> sections) =>
      <PageRouteInfo>[
        const TvHomeRoute(),
        for (final CategorySection section in sections)
          TvCategoryFeedRoute(rid: section.rid),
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
  List<CategorySection> _resolveSections(
    List<CategorySection> providerSections,
  ) {
    final String nextKey = sectionKeyOf(providerSections);
    if (nextKey != _sectionKey) {
      // Before the first list is applied there is no nested router state to
      // lose: keep the initial key so startup never remounts the home page.
      if (_categorySections.isNotEmpty) {
        final TabsRouter? tabsRouter = _tabsKey.currentState?.controller;
        if (tabsRouter != null) {
          _activeDestination = destinationAt(
            tabsRouter.activeIndex,
            _categorySections,
          );
        }
        // Force a fresh nested router on the next frame; its initial tab is
        // chosen from the identity-based index computed in build().
        _tabsKey = GlobalKey<AutoTabsRouterState>();
      }
      _sectionKey = nextKey;
    }
    _categorySections = providerSections;
    return providerSections;
  }

  /// Called whenever the rail changes destination, before `setActiveIndex`.
  void _noteActive(int index) =>
      _activeDestination = destinationAt(index, _categorySections);

  /// Opens the account centre as a fresh full page.
  ///
  /// A root push (not a tab switch) keeps the previous region exactly where it
  /// was, and Back returns the user to it without a rebuild.
  void _openAccount() {
    _shellKey.currentState?.clearBackdrop();
    context.router.root.push(const TvMineRoute());
  }

  @override
  Widget build(BuildContext context) {
    final Translations t = Translations.of(context);
    _maybeOfferUpdate(ref.read(updateControllerProvider));
    ref.listen<UpdateState>(
      updateControllerProvider,
      (_, UpdateState next) => _maybeOfferUpdate(next),
    );
    // Seed with the built-in regions so the rail and every destination route
    // exist on the first frame. The provider resolves to the same list, which
    // keeps `_sectionKey` stable and avoids remounting the tab router (and
    // its IndexedStack) right after startup.
    final List<CategorySection> sections = _resolveSections(
      dedupeCategorySections(
        ref.watch(categorySectionsProvider).value ?? builtInCategorySections,
      ),
    );

    // Official tab navigation: the router owns the active destination and
    // keeps every offstage tab alive. When the region list changes, a new key
    // plus remapped `homeIndex` keeps identity and index in sync.
    return AutoTabsRouter(
      key: _tabsKey,
      routes: _destinations(sections),
      // Tabs are home + regions; "mine" is no longer an index here.
      homeIndex: indexFor(
        _activeDestination,
        sections,
      ).clamp(0, sections.length),
      lazyLoad: true,
      duration: Duration.zero,
      builder: (BuildContext context, Widget child) => _TabsShellView(
        sections: _sections(t, sections),
        content: child,
        shellKey: _shellKey,
        onSearchActivated: _showSearchHint,
        onActiveChanged: _noteActive,
        onOpenAccount: _openAccount,
      ),
    );
  }
}

/// Bridges the scoped [TabsRouter] to the TV rail and its focus panes.
///
/// Focus moves along the rail preview a destination with a short debounce
/// ([SidebarSwitchDebouncer]) so sweeping past entries does not mount every
/// lazy route in between; confirming an entry switches immediately.
class _TabsShellView extends StatefulWidget {
  const _TabsShellView({
    required this.sections,
    required this.content,
    required this.shellKey,
    required this.onSearchActivated,
    required this.onActiveChanged,
    required this.onOpenAccount,
  });

  final List<TvShellSection> sections;
  final Widget content;
  final GlobalKey<TvShellState> shellKey;
  final VoidCallback onSearchActivated;
  final ValueChanged<int> onActiveChanged;

  /// Pushes the account page; the rail entry that triggers it is not a tab.
  final VoidCallback onOpenAccount;

  @override
  State<_TabsShellView> createState() => _TabsShellViewState();
}

class _TabsShellViewState extends State<_TabsShellView> {
  late final SidebarSwitchDebouncer _switcher = SidebarSwitchDebouncer(
    onSwitch: _commitSwitch,
  );

  /// Mirrors `TabsRouter.activeIndex` for the latest build.
  int _activeIndex = 0;

  @override
  void dispose() {
    _switcher.dispose();
    super.dispose();
  }

  /// Applies [index] to the tab router and keeps the shell identity in sync.
  void _commitSwitch(int index) {
    if (!mounted) return;
    final int count = widget.sections.length;
    // The account entry is not a tab, and out-of-range indexes are ignored.
    if (index < 0 || index >= count - 1) return;
    if (index == _activeIndex) return;
    widget.shellKey.currentState?.clearBackdrop();
    widget.onActiveChanged(index);
    _activeIndex = index;
    AutoTabsRouter.of(context, watch: false).setActiveIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    final TabsRouter tabsRouter = AutoTabsRouter.of(context, watch: true);
    final int count = widget.sections.length;
    final int activeIndex = tabsRouter.activeIndex.clamp(0, count - 1);
    _activeIndex = activeIndex;
    // The account entry is always the last rail section and never a tab.
    final int accountIndex = count - 1;

    void select(int index) {
      if (index < 0 || index >= count) return;
      // Focusing the account entry must not steal the tab selection; it only
      // previews nothing, and activating it pushes a page.
      if (index == accountIndex || index == activeIndex) {
        _switcher.cancel();
        return;
      }
      _switcher.preview(index);
    }

    return TvShell(
      sections: widget.sections,
      selectedIndex: activeIndex,
      onSelect: select,
      onActivate: (int index) {
        if (index == accountIndex) {
          _switcher.cancel();
          widget.onOpenAccount();
          return;
        }
        final bool switching = index != activeIndex;
        _switcher.activate(index);
        if (switching) {
          // The destination may be lazily built on the next frame; wait for
          // it so focus lands on the incoming page, not the outgoing one.
          WidgetsBinding.instance.ensureVisualUpdate();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            widget.shellKey.currentState?.focusContentPane();
          });
        } else {
          widget.shellKey.currentState?.focusContentPane();
        }
      },
      searchHint: Translations.of(context).common.search,
      onSearchActivated: widget.onSearchActivated,
      content: widget.content,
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
