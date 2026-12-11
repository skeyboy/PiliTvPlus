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
import 'package:pili_tv/app.dart' as _i1;
import 'package:pili_tv/src/section_pages.dart' as _i2;

/// generated route for
/// [_i1.PlaceholderPage]
class PlaceholderRoute extends _i3.PageRouteInfo<void> {
  const PlaceholderRoute({List<_i3.PageRouteInfo>? children})
    : super(PlaceholderRoute.name, initialChildren: children);

  static const String name = 'PlaceholderRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.PlaceholderPage();
    },
  );
}

/// generated route for
/// [_i2.TvCategoryFeedPage]
class TvCategoryFeedRoute extends _i3.PageRouteInfo<TvCategoryFeedRouteArgs> {
  TvCategoryFeedRoute({
    _i4.Key? key,
    required int rid,
    List<_i3.PageRouteInfo>? children,
  }) : super(
         TvCategoryFeedRoute.name,
         args: TvCategoryFeedRouteArgs(key: key, rid: rid),
         rawPathParams: {'rid': rid},
         initialChildren: children,
       );

  static const String name = 'TvCategoryFeedRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<TvCategoryFeedRouteArgs>(
        orElse: () => TvCategoryFeedRouteArgs(rid: pathParams.getInt('rid')),
      );
      return _i2.TvCategoryFeedPage(key: args.key, rid: args.rid);
    },
  );
}

class TvCategoryFeedRouteArgs {
  const TvCategoryFeedRouteArgs({this.key, required this.rid});

  final _i4.Key? key;

  final int rid;

  @override
  String toString() {
    return 'TvCategoryFeedRouteArgs{key: $key, rid: $rid}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TvCategoryFeedRouteArgs) return false;
    return key == other.key && rid == other.rid;
  }

  @override
  int get hashCode => key.hashCode ^ rid.hashCode;
}

/// generated route for
/// [_i2.TvHomeFeedPage]
class TvHomeFeedRoute extends _i3.PageRouteInfo<void> {
  const TvHomeFeedRoute({List<_i3.PageRouteInfo>? children})
    : super(TvHomeFeedRoute.name, initialChildren: children);

  static const String name = 'TvHomeFeedRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i2.TvHomeFeedPage();
    },
  );
}

/// generated route for
/// [_i2.TvMinePage]
class TvMineRoute extends _i3.PageRouteInfo<void> {
  const TvMineRoute({List<_i3.PageRouteInfo>? children})
    : super(TvMineRoute.name, initialChildren: children);

  static const String name = 'TvMineRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i2.TvMinePage();
    },
  );
}

/// generated route for
/// [_i1.TvShellPage]
class TvShellRoute extends _i3.PageRouteInfo<void> {
  const TvShellRoute({List<_i3.PageRouteInfo>? children})
    : super(TvShellRoute.name, initialChildren: children);

  static const String name = 'TvShellRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.TvShellPage();
    },
  );
}
