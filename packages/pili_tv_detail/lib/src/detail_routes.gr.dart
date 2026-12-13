// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i3;
import 'package:flutter/widgets.dart' as _i4;
import 'package:pili_tv_detail/src/tv_detail_page.dart' as _i2;
import 'package:pili_tv_detail/src/tv_detail_sections.dart' as _i1;

/// generated route for
/// [_i1.TvDetailCommentsPage]
class TvDetailCommentsRoute extends _i3.PageRouteInfo<void> {
  const TvDetailCommentsRoute({List<_i3.PageRouteInfo>? children})
    : super(TvDetailCommentsRoute.name, initialChildren: children);

  static const String name = 'TvDetailCommentsRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.TvDetailCommentsPage();
    },
  );
}

/// generated route for
/// [_i1.TvDetailEpisodesPage]
class TvDetailEpisodesRoute extends _i3.PageRouteInfo<void> {
  const TvDetailEpisodesRoute({List<_i3.PageRouteInfo>? children})
    : super(TvDetailEpisodesRoute.name, initialChildren: children);

  static const String name = 'TvDetailEpisodesRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.TvDetailEpisodesPage();
    },
  );
}

/// generated route for
/// [_i1.TvDetailFullscreenPage]
class TvDetailFullscreenRoute extends _i3.PageRouteInfo<void> {
  const TvDetailFullscreenRoute({List<_i3.PageRouteInfo>? children})
    : super(TvDetailFullscreenRoute.name, initialChildren: children);

  static const String name = 'TvDetailFullscreenRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.TvDetailFullscreenPage();
    },
  );
}

/// generated route for
/// [_i1.TvDetailOverviewPage]
class TvDetailOverviewRoute extends _i3.PageRouteInfo<void> {
  const TvDetailOverviewRoute({List<_i3.PageRouteInfo>? children})
    : super(TvDetailOverviewRoute.name, initialChildren: children);

  static const String name = 'TvDetailOverviewRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.TvDetailOverviewPage();
    },
  );
}

/// generated route for
/// [_i2.TvDetailPage]
class TvDetailRoute extends _i3.PageRouteInfo<TvDetailRouteArgs> {
  TvDetailRoute({
    _i4.Key? key,
    required String bvid,
    List<_i3.PageRouteInfo>? children,
  }) : super(
         TvDetailRoute.name,
         args: TvDetailRouteArgs(key: key, bvid: bvid),
         rawPathParams: {'bvid': bvid},
         initialChildren: children,
       );

  static const String name = 'TvDetailRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<TvDetailRouteArgs>(
        orElse: () => TvDetailRouteArgs(bvid: pathParams.getString('bvid')),
      );
      return _i2.TvDetailPage(key: args.key, bvid: args.bvid);
    },
  );
}

class TvDetailRouteArgs {
  const TvDetailRouteArgs({this.key, required this.bvid});

  final _i4.Key? key;

  final String bvid;

  @override
  String toString() {
    return 'TvDetailRouteArgs{key: $key, bvid: $bvid}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TvDetailRouteArgs) return false;
    return key == other.key && bvid == other.bvid;
  }

  @override
  int get hashCode => key.hashCode ^ bvid.hashCode;
}

/// generated route for
/// [_i1.TvDetailRelatedPage]
class TvDetailRelatedRoute extends _i3.PageRouteInfo<void> {
  const TvDetailRelatedRoute({List<_i3.PageRouteInfo>? children})
    : super(TvDetailRelatedRoute.name, initialChildren: children);

  static const String name = 'TvDetailRelatedRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.TvDetailRelatedPage();
    },
  );
}

/// generated route for
/// [_i1.TvDetailSeasonPage]
class TvDetailSeasonRoute extends _i3.PageRouteInfo<void> {
  const TvDetailSeasonRoute({List<_i3.PageRouteInfo>? children})
    : super(TvDetailSeasonRoute.name, initialChildren: children);

  static const String name = 'TvDetailSeasonRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.TvDetailSeasonPage();
    },
  );
}
