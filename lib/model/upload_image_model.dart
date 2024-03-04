import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_image_model.g.dart';
part 'upload_image_model.freezed.dart';

@freezed
class UploadImageModel with _$UploadImageModel{
  const factory UploadImageModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _UploadImageModel;

  factory UploadImageModel.fromJson(Map<String, dynamic> json) => _$UploadImageModelFromJson(json);
}