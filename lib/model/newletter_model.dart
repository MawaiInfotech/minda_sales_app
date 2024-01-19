import 'package:freezed_annotation/freezed_annotation.dart';

part 'newletter_model.g.dart';
part 'newletter_model.freezed.dart';

@freezed
class NewletterModel with _$NewletterModel{
  const factory NewletterModel({
    @JsonKey(name: "id") @Default(0) int id,
    @JsonKey(name: "date") @Default("") String date,
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "image") @Default("") String image,
    @JsonKey(name: "pdf") @Default("") String pdf,
    @JsonKey(name: "image_path") @Default("") String imagePath,
    @JsonKey(name: "pdf_path") @Default("") String pdfPath,
  }) = _NewletterModel;

  factory NewletterModel.fromJson(Map<String, dynamic> json) => _$NewletterModelFromJson(json);
}