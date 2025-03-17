import 'package:freezed_annotation/freezed_annotation.dart';

part 'popup_media_model.g.dart';
part 'popup_media_model.freezed.dart';

@freezed
class PopupMediaModel with _$PopupMediaModel{
  const factory PopupMediaModel({
    @JsonKey(name: "id") @Default(0) int id,
    @JsonKey(name: "prod_id") @Default("") String prod_id,
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "type") @Default("") String type,
    @JsonKey(name: "media") @Default("") String media,
    @JsonKey(name: "vid_type") @Default("") String vidType,
    @JsonKey(name: "image_path") @Default("") String image_path,
  }) = _PopupMediaModel;

  factory PopupMediaModel.fromJson(Map<String, dynamic> json) => _$PopupMediaModelFromJson(json);
}