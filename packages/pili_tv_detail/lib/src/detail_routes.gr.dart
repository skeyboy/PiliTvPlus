// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i2;
import 'package:flutter/widgets.dart' as _i3;
import 'package:pili_tv_detail/src/tv_detail_page.dart' as _i1;

/// generated route for
/// [_i1.TvDetailPage]
class TvDetailRoute extends _i2.PageRouteInfo<TvDetailRouteArgs> {
  TvDetailRoute({
    _i3.Key? key,
    required String bvid,
    List<_i2.PageRouteInfo>? children,
  }) : super(
         TvDetailRoute.name,
         args: TvDetailRouteArgs(key: key, bvid: bvid),
         rawPathParams: {'bvid': bvid},
         initialChildren: children,
       );

  static const String name = 'TvDetailRoute';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<TvDetailRouteArgs>(
        orElse: () => TvDetailRouteArgs(bvid: pathParams.getString('bvid')),
      );
      return _i1.TvDetailPage(key: args.key, bvid: args.bvid);
    },
  );
}

class TvDetailRouteArgs {
  const TvDetailRouteArgs({this.key, required this.bvid});

  final _i3.Key? key;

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
