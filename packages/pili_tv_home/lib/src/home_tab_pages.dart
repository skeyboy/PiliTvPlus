library;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:pili_tv_data/pili_tv_data.dart';

import 'tv_home_section.dart';

/// Thin route shells for the four home feeds.
///
/// Each tab is a real child route of [TvHomeRoute]. Keeping the wrappers
/// argument-free makes their generated `PageRouteInfo` stable, so
/// `AutoTabsRouter` can compare routes and preserve each tab's state.

@RoutePage()
class TvHomeRecommendPage extends StatelessWidget {
  const TvHomeRecommendPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const TvHomeFeedPage(tab: FeedTab.recommend);
}

@RoutePage()
class TvHomePopularPage extends StatelessWidget {
  const TvHomePopularPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const TvHomeFeedPage(tab: FeedTab.popular);
}

@RoutePage()
class TvHomeRankingPage extends StatelessWidget {
  const TvHomeRankingPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const TvHomeFeedPage(tab: FeedTab.ranking);
}

@RoutePage()
class TvHomeBangumiPage extends StatelessWidget {
  const TvHomeBangumiPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const TvHomeFeedPage(tab: FeedTab.bangumi);
}
