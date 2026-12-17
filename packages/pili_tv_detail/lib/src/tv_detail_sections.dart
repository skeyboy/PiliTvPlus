library;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';

import 'tv_detail_page.dart';

/// Thin route shells around the existing detail UI.
///
/// The outer [TvDetailPage] owns the player, the play history and the resume
/// points; these pages only pick which part of that UI to render and forward
/// remote Back / fullscreen actions. Keeping them separate makes every section
/// a real route, so Back walks the sections before leaving the detail page.

/// Overview: player + uploader rail + one-row related rail.
@RoutePage()
class TvDetailOverviewPage extends StatelessWidget {
  const TvDetailOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TvDetailHost host = TvDetailHostScope.of(context);
    return TvBackScope(
      onBack: host.handleBack,
      child: host.buildOverview(context),
    );
  }
}

/// Right-pane tab: UP-owner collection episodes for the current video.
@RoutePage()
class TvDetailSeasonPage extends StatelessWidget {
  const TvDetailSeasonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TvDetailHost host = TvDetailHostScope.of(context);
    return host.buildDetailTab(context, DetailTab.season);
  }
}

/// Right-pane tab: comment stream for the current video.
@RoutePage()
class TvDetailCommentsPage extends StatelessWidget {
  const TvDetailCommentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TvDetailHost host = TvDetailHostScope.of(context);
    return host.buildDetailTab(context, DetailTab.comments);
  }
}

/// Right-pane tab: related recommendations for the current video.
@RoutePage()
class TvDetailRelatedPage extends StatelessWidget {
  const TvDetailRelatedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TvDetailHost host = TvDetailHostScope.of(context);
    return host.buildDetailTab(context, DetailTab.related);
  }
}

/// Full same-uploader / episode list.
@RoutePage()
class TvDetailEpisodesPage extends StatelessWidget {
  const TvDetailEpisodesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TvDetailHost host = TvDetailHostScope.of(context);
    return TvBackScope(
      onBack: () {
        context.router.maybePop();
        return true;
      },
      child: host.buildEpisodes(context),
    );
  }
}

/// Full-bleed playback. Popping always lands back on the overview section.
@RoutePage()
class TvDetailFullscreenPage extends StatelessWidget {
  const TvDetailFullscreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TvDetailHost host = TvDetailHostScope.of(context);
    void exit() {
      // Leaving fullscreen with a sheet still up would keep it open for the
      // next visit, so drop both as part of the exit.
      host.closeEpisodeSheet();
      host.closeQualitySheet();
      context.router.maybePop().then((_) => host.focusPlayer());
    }

    return TvBackScope(
      onBack: () {
        // A modal sheet sits above the picture: Back must dismiss it before it
        // can leave fullscreen.
        if (host.closeEpisodeSheet()) return true;
        if (host.closeQualitySheet()) return true;
        exit();
        return true;
      },
      child: host.buildFullscreen(onToggleFullscreen: exit),
    );
  }
}
