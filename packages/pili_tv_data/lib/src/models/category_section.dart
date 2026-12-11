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
