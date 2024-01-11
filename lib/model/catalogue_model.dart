import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalogue_model.g.dart';
part 'catalogue_model.freezed.dart';

@freezed
class CatalogueModel with _$CatalogueModel{
  const factory CatalogueModel({
    @JsonKey(name: "id") @Default(0) int id,
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "image") @Default("") String image,
    @JsonKey(name: "pdf") @Default("") String pdf,
    @JsonKey(name: "image_path") @Default("") String imagePath,
    @JsonKey(name: "pdf_path") @Default("") String pdfPath,
  }) = _CatalogueModel;

  factory CatalogueModel.fromJson(Map<String, dynamic> json) => _$CatalogueModelFromJson(json);
}