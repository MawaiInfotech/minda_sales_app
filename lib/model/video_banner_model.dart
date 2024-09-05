import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_banner_model.g.dart';
part 'video_banner_model.freezed.dart';

@freezed
class VideoBannerModel with _$VideoBannerModel{
  const factory VideoBannerModel({
    @JsonKey(name: "link") @Default("") String link,
    @JsonKey(name: "image_path") @Default("") String image_path,
    @JsonKey(name: "video_path") @Default("") String video_path,
  }) = _VideoBannerModel;

  factory VideoBannerModel.fromJson(Map<String, dynamic> json) => _$VideoBannerModelFromJson(json);
}