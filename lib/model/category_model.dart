import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_model.g.dart';
part 'category_model.freezed.dart';

@freezed
class CategoryModel with _$CategoryModel{
  const factory CategoryModel({
    @JsonKey(name: "cate_cd") @Default("") String controlCode,
    @JsonKey(name: "cate_desc") @Default("") String meaning,
    @JsonKey(name: "img") @Default("") String image,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) => _$CategoryModelFromJson(json);
}