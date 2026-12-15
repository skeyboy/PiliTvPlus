import 'dart:convert';

import 'package:pili_tv_cache/pili_tv_cache.dart';

import '../models/category_subcategory.dart';
import '../models/comment_page.dart';
import '../models/feed_tab.dart';
import '../models/video_card_model.dart';
import '../models/video_detail_model.dart';

/// Conversion helpers between the UI models and the cache module's plain
/// value objects / JSON payloads. Kept here so the cache module stays free of
/// a dependency on `pili_tv_data`.
abstract final class CacheMappers {
  static CachedVideoCard toCached(VideoCardModel card) => CachedVideoCard(
    bvid: card.id,
    title: card.title,
    coverUrl: card.coverUrl,
    author: card.author,
    badge: card.badge,
    durationSeconds: card.durationSeconds,
    viewCount: card.viewCount,
    danmakuCount: card.danmakuCount,
  );

  static VideoCardModel fromCached(CachedVideoCard card) => VideoCardModel(
    id: card.bvid,
    title: card.title,
    coverUrl: card.coverUrl,
    author: card.author,
    badge: card.badge,
    durationSeconds: card.durationSeconds,
    viewCount: card.viewCount,
    danmakuCount: card.danmakuCount,
  );

  static List<CachedVideoCard> cardsToCached(List<VideoCardModel> cards) =>
      cards.map(toCached).toList(growable: false);

  static List<VideoCardModel> cardsFromCached(List<CachedVideoCard> cards) =>
      cards.map(fromCached).toList(growable: false);

  /// Stable cache key for a repository feed method.
  static String feedKey(FeedTab tab) => CacheKeys.feed(tab.name);

  /// Stable cache key for a category feed (subRid 0 means the parent region).
  static String categoryKey(int rid, int? subRid) => CacheKeys.category(rid, subRid);

  // ---- JSON payloads for models without a dedicated normalized table ----

  static String detailToJson(VideoDetailModel detail) => jsonEncode(detail.toJson());

  static VideoDetailModel detailFromJson(String payload) =>
      VideoDetailModel.fromJson(
        jsonDecode(payload) as Map<String, Object?>,
      );

  static String commentPageToJson(CommentPage page) => jsonEncode(page.toJson());

  static CommentPage commentPageFromJson(String payload) =>
      CommentPage.fromJson(jsonDecode(payload) as Map<String, Object?>);

  // CategorySubcategory is a plain class without JSON codegen, so map by hand.
  static String subCategoriesToJson(List<CategorySubcategory> items) =>
      jsonEncode(
        items
            .map((e) => <String, Object?>{
                  'rid': e.rid,
                  'name': e.name,
                  'count': e.count,
                })
            .toList(),
      );

  static List<CategorySubcategory> subCategoriesFromJson(String payload) {
    final List<Object?> decoded = jsonDecode(payload) as List<Object?>;
    return decoded
        .whereType<Map<String, Object?>>()
        .map(
          (e) => CategorySubcategory(
            rid: (e['rid'] as num).toInt(),
            name: e['name'] as String,
            count: (e['count'] as num).toInt(),
          ),
        )
        .toList(growable: false);
  }
}
