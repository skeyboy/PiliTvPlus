import 'package:freezed_annotation/freezed_annotation.dart';

part 'popular_owner.freezed.dart';
part 'popular_owner.g.dart';

/// Uploader information embedded in a popular/recording item.
@freezed
abstract class PopularOwner with _$PopularOwner {
  const factory PopularOwner({
    @JsonKey(name: 'mid') @Default(0) int mid,
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'face') @Default('') String face,
  }) = _PopularOwner;

  factory PopularOwner.fromJson(Map<String, Object?> json) =>
      _$PopularOwnerFromJson(json);
}
