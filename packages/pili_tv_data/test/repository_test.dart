import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_data/src/api/pili_api.dart';
import 'package:pili_tv_data/src/models/login_poll_response.dart';
import 'package:pili_tv_data/src/models/login_qr_response.dart';
import 'package:pili_tv_data/src/models/nav_response.dart';
import 'package:pili_tv_data/src/models/play_url_response.dart';
import 'package:pili_tv_data/src/models/popular_item.dart';
import 'package:pili_tv_data/src/models/popular_response.dart';
import 'package:pili_tv_data/src/models/video_detail_response.dart';

/// Only the endpoints under test are implemented; everything else throws so
/// an accidental extra request fails the test loudly.
class FakePiliApi implements PiliApi {
  List<PopularItem> archives = const <PopularItem>[];
  int? lastRegionPageSize;
  String favFoldersJson = '{"code":0,"data":{"list":[]}}';
  String favResourcesJson = '{"code":0,"data":{"medias":[]}}';
  String watchLaterJson = '{"code":0,"data":{"list":[]}}';
  String historyJson = '{"code":0,"data":{"list":[],"cursor":{"max":0}}}';

  @override
  Future<RegionResponse> region({
    required int rid,
    int page = 1,
    int pageSize = 20,
  }) async {
    lastRegionPageSize = pageSize;
    return RegionResponse(code: 0, data: RegionData(archives: archives));
  }

  @override
  Future<String> favFolders({
    required int mid,
    int page = 1,
    int pageSize = 20,
  }) async => favFoldersJson;

  @override
  Future<String> favResources({
    required int mediaId,
    int page = 1,
    int pageSize = 20,
  }) async => favResourcesJson;

  @override
  Future<String> watchLater({int page = 1, int pageSize = 20}) async =>
      watchLaterJson;

  @override
  Future<String> history({int max = 0, int pageSize = 20}) async => historyJson;

  @override
  Future<String> danmaku(int cid) => throw UnimplementedError();

  @override
  Future<PopularResponse> popular({int page = 1, int pageSize = 20}) =>
      throw UnimplementedError();

  @override
  Future<PopularResponse> recommend({int page = 1, int pageSize = 20}) =>
      throw UnimplementedError();

  @override
  Future<PopularResponse> ranking({int rid = 0}) => throw UnimplementedError();

  @override
  Future<VideoDetailResponse> detail({required String bvid}) =>
      throw UnimplementedError();

  @override
  Future<RelatedResponse> related({required String bvid}) =>
      throw UnimplementedError();

  @override
  Future<ReplyResponse> comments({
    required int oid,
    int next = 0,
    int pageSize = 20,
    int type = 1,
    int mode = 3,
  }) => throw UnimplementedError();

  @override
  Future<PlayUrlResponse> playUrl({
    required String bvid,
    required int cid,
    int quality = 64,
    int fnval = 0,
    int fnver = 0,
    int fourk = 1,
  }) => throw UnimplementedError();

  @override
  Future<LoginQrResponse> loginQrGenerate() => throw UnimplementedError();

  @override
  Future<LoginPollResponse> loginQrPoll({required String qrcodeKey}) =>
      throw UnimplementedError();

  @override
  Future<NavResponse> nav() => throw UnimplementedError();

  @override
  Future<NavStatResponse> navStat() => throw UnimplementedError();
}

PopularItem archive(String bvid, int tid, String tname) => PopularItem(
  bvid: bvid,
  tid: tid,
  tname: tname,
  title: bvid,
  pic: 'https://example.com/$bvid.jpg',
);

void main() {
  late FakePiliApi api;
  late PiliRepositoryImpl repository;

  setUp(() {
    api = FakePiliApi();
    repository = PiliRepositoryImpl(api);
  });

  test('sidebar has only top-level regions that newlist can serve', () async {
    final List<CategorySection> sections = await repository.loadCategories();
    expect(sections, isNotEmpty);
    final List<int> rids = sections
        .map((CategorySection s) => s.rid)
        .toList(growable: false);
    expect(rids, contains(1));
    expect(rids, contains(4));
    // Regions whose `/newlist` feed is real but that the sidebar used to skip.
    expect(rids, containsAll(<int>[5, 155, 202]));
    // Secondary ids mined from /popular and the PGC-only 国创 id used to end
    // up here, then served offline samples when tapped.
    for (final int rid in <int>[17, 21, 22, 24, 168, 71, 217, 223, 234]) {
      expect(rids, isNot(contains(rid)));
    }
  });

  test(
    'sub-categories are grouped from real archives, parent id excluded',
    () async {
      api.archives = <PopularItem>[
        archive('a', 25, 'MMD·3D'),
        archive('b', 25, 'MMD·3D'),
        archive('c', 47, '同人·手书'),
        archive('d', 1, '动画'),
        archive('e', 0, ''),
      ];
      final List<CategorySubcategory> subs = await repository.loadSubCategories(
        1,
      );
      // 47 appears once and is still a tab: dropping singletons used to hide
      // real second-level regions such as 原创音乐 or 电子竞技.
      expect(subs.map((CategorySubcategory s) => s.rid), <int>[25, 47]);
      expect(subs.first.name, 'MMD·3D');
      expect(subs.first.count, 2);
      expect(subs.last.count, 1);
    },
  );

  test(
    'sub-category feed filters the parent page and requests 50 archives',
    () async {
      api.archives = <PopularItem>[
        archive('a', 25, 'MMD·3D'),
        archive('b', 47, '同人·手书'),
      ];
      final FeedPage page = await repository.loadCategoryFeed(
        1,
        page: 1,
        subRid: 25,
      );
      expect(api.lastRegionPageSize, 50);
      expect(page.items.map((VideoCardModel v) => v.id), <String>['a']);
      expect(page.hasMore, isFalse);
    },
  );

  test(
    'an empty region feed stays empty instead of showing mock cards',
    () async {
      final FeedPage page = await repository.loadCategoryFeed(17, page: 1);
      expect(page.items, isEmpty);
      expect(page.hasMore, isFalse);
    },
  );

  test('account library endpoints decode the shared video envelope', () async {
    api.favFoldersJson =
        '{"code":0,"data":{"list":[{"id":9,"title":"合集","cover":"http://x/a.jpg","media_count":3}]}}';
    // `fav/resource/list` names the uploader `upper`, not `owner`.
    api.favResourcesJson =
        '{"code":0,"data":{"medias":[{"bvid":"BV1","title":"视频","pic":"http://x/b.jpg","upper":{"name":"UP"},"stat":{"view":12},"duration":60}]}}';
    api.watchLaterJson =
        '{"code":0,"data":{"list":[{"bvid":"BV2","title":"稍后","pic":"//x/c.jpg","owner":{"name":"UP2"}}]}}';
    api.historyJson =
        '{"code":0,"data":{"list":[{"title":"看过","cover":"http://x/d.jpg","author_name":"UP3","history":{"bvid":"BV3"}}],"cursor":{"max":0}}}';

    final List<UserFolder> folders = await repository.loadFavFolders(mid: 42);
    expect(folders.single.id, 9);
    expect(folders.single.coverUrl, 'https://x/a.jpg');
    expect(folders.single.count, 3);

    final FeedPage fav = await repository.loadFavFolder(9);
    expect(fav.items.single.id, 'BV1');
    expect(fav.items.single.coverUrl, 'https://x/b.jpg');
    expect(fav.items.single.viewCount, 12);

    final FeedPage later = await repository.loadWatchLater();
    expect(later.items.single.id, 'BV2');
    expect(later.items.single.author, 'UP2');

    final FeedPage history = await repository.loadHistory();
    expect(history.items.single.id, 'BV3');
  });

  test('signed-out library responses degrade to empty pages', () async {
    api.favFoldersJson = '{"code":-101,"message":"账号未登录"}';
    api.watchLaterJson = 'not json';
    expect(await repository.loadFavFolders(mid: 0), isEmpty);
    expect((await repository.loadWatchLater()).items, isEmpty);
  });
}
