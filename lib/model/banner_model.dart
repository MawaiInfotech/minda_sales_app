import 'package:freezed_annotation/freezed_annotation.dart';

part 'banner_model.g.dart';
part 'banner_model.freezed.dart';

@freezed
class BannerModel with _$BannerModel{
  const factory BannerModel({
    @JsonKey(name: "part_no") @Default("") String part_no,
    @JsonKey(name: "image_path") @Default("") String imagePath,
  }) = _BannerModel;

  factory BannerModel.fromJson(Map<String, dynamic> json) => _$BannerModelFromJson(json);
}