import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_card_model.freezed.dart';
part 'video_card_model.g.dart';

/// UI-facing, tab-agnostic video card model.
@freezed
abstract class VideoCardModel with _$VideoCardModel {
  const factory VideoCardModel({
    required String id,
    required String title,
    required String coverUrl,
    required String author,
    @Default('') String badge,
    @Default(0) int durationSeconds,
    @Default(0) int viewCount,
    @Default(0) int danmakuCount,
  }) = _VideoCardModel;

  factory VideoCardModel.fromJson(Map<String, Object?> json) =>
      _$VideoCardModelFromJson(json);
}
