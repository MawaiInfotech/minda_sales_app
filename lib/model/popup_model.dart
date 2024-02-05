import 'package:freezed_annotation/freezed_annotation.dart';

part 'popup_model.g.dart';
part 'popup_model.freezed.dart';

@freezed
class PopUpModel with _$PopUpModel{
  const factory PopUpModel({
    @JsonKey(name: "id") @Default(0) int id,
    @JsonKey(name: "image") @Default('') String image,
    @JsonKey(name: "part_no") @Default('') String partNo,
    @JsonKey(name: "type") @Default('') String type,
    @JsonKey(name: "image_path") @Default('') String imagePath,
  }) = _PopUpModel;

  factory PopUpModel.fromJson(Map<String, dynamic> json) => _$PopUpModelFromJson(json);
}