import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_cache/pili_tv_cache.dart';

AppDatabase _newDb() => AppDatabase(NativeDatabase.memory());

CachedVideoCard card(String bvid, {int views = 0, int danmaku = 0}) =>
    CachedVideoCard(
      bvid: bvid,
      title: 'title-$bvid',
      coverUrl: 'https://img/$bvid.png',
      author: 'author-$bvid',
      badge: '',
      durationSeconds: 100,
      viewCount: views,
      danmakuCount: danmaku,
    );

void main() {
  group('CacheMerger', () {
    test('network items win and keep network order', () {
      final merged = CacheMerger.mergeCards(
        [card('a', views: 1), card('b', views: 2)],
        [card('b', views: 20), card('c', views: 30)],
      );
      expect(merged.map((e) => e.bvid), ['b', 'c', 'a']);
      // Fresh network value for the duplicate bvid is used.
      expect(merged.first.viewCount, 20);
    });

    test('empty bvid rows are dropped', () {
      final merged = CacheMerger.mergeCards([card('')], [card('x'), card('')]);
      expect(merged.map((e) => e.bvid), ['x']);
    });

    test('isFresh respects ttl and future timestamps', () {
      final now = DateTime(2026, 1, 1, 12);
      expect(
        CacheMerger.isFresh(
          now.subtract(const Duration(hours: 1)),
          const Duration(hours: 2),
          now: now,
        ),
        isTrue,
      );
      expect(
        CacheMerger.isFresh(
          now.subtract(const Duration(hours: 3)),
          const Duration(hours: 2),
          now: now,
        ),
        isFalse,
      );
      expect(
        CacheMerger.isFresh(null, const Duration(hours: 2), now: now),
        isFalse,
      );
      expect(
        CacheMerger.isFresh(
          now.add(const Duration(minutes: 1)),
          const Duration(hours: 2),
          now: now,
        ),
        isFalse,
      );
    });
  });

  group('CacheStore feed', () {
    test('writes and reads a page back in API order', () async {
      final db = _newDb();
      final store = CacheStore(db);
      await store.writeFeed(
        feedKey: CacheKeys.feed('recommend'),
        page: 1,
        items: [card('a'), card('b'), card('c')],
        hasMore: true,
      );

      final page = await store.readFeed(CacheKeys.feed('recommend'), 1);
      expect(page, isNotNull);
      expect(page!.items.map((e) => e.bvid), ['a', 'b', 'c']);
      expect(page.hasMore, isTrue);
      await db.close();
    });

    test('re-writing a page replaces its slice without duplicate rows', () async {
      final db = _newDb();
      final store = CacheStore(db);
      final key = CacheKeys.feed('popular');
      await store.writeFeed(
        feedKey: key,
        page: 1,
        items: [card('a', views: 10), card('b', views: 20)],
        hasMore: true,
      );
      // Second load returns the same two videos, with a fresher view count for
      // 'a' and a different order. The page must reflect the new data exactly.
      await store.writeFeed(
        feedKey: key,
        page: 1,
        items: [card('b', views: 20), card('a', views: 99)],
        hasMore: false,
      );

      final page = await store.readFeed(key, 1);
      expect(page!.items.map((e) => e.bvid), ['b', 'a']);
      expect(page.items.firstWhere((e) => e.bvid == 'a').viewCount, 99);
      expect(page.hasMore, isFalse);
      await db.close();
    });

    test('same video in two feeds updates one normalized row', () async {
      final db = _newDb();
      final store = CacheStore(db);
      final recommend = CacheKeys.feed('recommend');
      final ranking = CacheKeys.feed('ranking');

      await store.writeFeed(
        feedKey: recommend,
        page: 1,
        items: [card('shared', views: 5)],
        hasMore: true,
      );
      await store.writeFeed(
        feedKey: ranking,
        page: 1,
        items: [card('shared', views: 50)],
        hasMore: true,
      );

      final fromRecommend = await store.readFeed(recommend, 1);
      final fromRanking = await store.readFeed(ranking, 1);
      // The single normalized row now carries the freshest secondary data, so
      // both feeds observe the updated view count.
      expect(fromRecommend!.items.single.viewCount, 50);
      expect(fromRanking!.items.single.viewCount, 50);
      await db.close();
    });
  });

  group('CacheStore json payloads', () {
    test('detail and comment pages round-trip and upsert', () async {
      final db = _newDb();
      final store = CacheStore(db);
      await store.writeDetail('BV1', '{"title":"a"}');
      await store.writeDetail('BV1', '{"title":"b"}');
      expect((await store.readDetail('BV1'))!.payload, '{"title":"b"}');

      await store.writeCommentPage(42, 0, '{"next":1}');
      await store.writeCommentPage(42, 1, '{"next":2}');
      expect((await store.readCommentPage(42, 0))!.payload, '{"next":1}');
      expect((await store.readCommentPage(42, 1))!.payload, '{"next":2}');
      await db.close();
    });

    test('clear removes everything', () async {
      final db = _newDb();
      final store = CacheStore(db);
      await store.writeFeed(
        feedKey: CacheKeys.feed('recommend'),
        page: 1,
        items: [card('a')],
        hasMore: true,
      );
      await store.writeDetail('BV1', '{}');
      await store.clear();
      expect(await store.readFeed(CacheKeys.feed('recommend'), 1), isNull);
      expect(await store.readDetail('BV1'), isNull);
      await db.close();
    });

    test('stats counts each table and clears back to empty', () async {
      final db = _newDb();
      final store = CacheStore(db);
      final empty = await store.stats();
      expect(empty.totalEntries, 0);
      expect(empty.lastUpdated, isNull);

      await store.writeFeed(
        feedKey: CacheKeys.feed('recommend'),
        page: 1,
        items: [card('a'), card('b')],
        hasMore: true,
      );
      await store.writeDetail('BV1', '{}');
      await store.writeCommentPage(42, 0, '{"next":1}');

      final stats = await store.stats();
      expect(stats.feedPages, 1);
      expect(stats.videos, 2);
      expect(stats.details, 1);
      expect(stats.commentPages, 1);
      expect(stats.jsonEntries, 0);
      expect(stats.totalEntries, 5);
      expect(stats.lastUpdated, isNotNull);

      await store.clear();
      expect((await store.stats()).totalEntries, 0);
      await db.close();
    });
  });
}
