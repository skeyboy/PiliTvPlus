import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_section.freezed.dart';

/// One sidebar section entry consumed by the TV shell.
///
/// [rid] is the Bilibili region id used by `category/:rid`; [name] is the
/// display label (online name when available, built-in Chinese name otherwise).
/// [sortOrder] keeps the merged list stable: built-ins come first in their
/// declared order, extra online entries follow.
@freezed
abstract class CategorySection with _$CategorySection {
  const factory CategorySection({
    required int rid,
    required String name,
    @Default(0) int sortOrder,
  }) = _CategorySection;
}

/// Sidebar regions shipped with the app, in display order.
///
/// Regions are stable and tiny, so they are checked in rather than fetched.
/// Storing them as a top-level constant lets the shell render the full rail
/// and its routes on the very first frame instead of waiting one async hop for
/// `categorySectionsProvider` — that hop used to change the route list right
/// after startup and remount the entire tab stack.
const List<CategorySection> builtInCategorySections = <CategorySection>[
  CategorySection(rid: 1, name: '动画', sortOrder: 0),
  CategorySection(rid: 13, name: '番剧', sortOrder: 1),
  CategorySection(rid: 3, name: '音乐', sortOrder: 2),
  CategorySection(rid: 129, name: '舞蹈', sortOrder: 3),
  CategorySection(rid: 4, name: '游戏', sortOrder: 4),
  CategorySection(rid: 36, name: '知识', sortOrder: 5),
  CategorySection(rid: 188, name: '科技', sortOrder: 6),
  CategorySection(rid: 160, name: '生活', sortOrder: 7),
  CategorySection(rid: 211, name: '美食', sortOrder: 8),
  CategorySection(rid: 119, name: '鬼畜', sortOrder: 9),
  CategorySection(rid: 155, name: '时尚', sortOrder: 10),
  CategorySection(rid: 202, name: '资讯', sortOrder: 11),
  CategorySection(rid: 5, name: '娱乐', sortOrder: 12),
  CategorySection(rid: 23, name: '电影', sortOrder: 13),
  CategorySection(rid: 11, name: '电视剧', sortOrder: 14),
  CategorySection(rid: 177, name: '纪录片', sortOrder: 15),
  CategorySection(rid: 181, name: '影视', sortOrder: 16),
];
