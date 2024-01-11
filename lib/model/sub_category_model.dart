import 'package:freezed_annotation/freezed_annotation.dart';

part 'sub_category_model.g.dart';
part 'sub_category_model.freezed.dart';

@freezed
class SubCategoryModel with _$SubCategoryModel{
  const factory SubCategoryModel({
    @JsonKey(name: "cate_cd") @Default("") String controlCode,
    @JsonKey(name: "cate_desc") @Default("") String meaning,
    @JsonKey(name: "img") @Default("") String image,
  }) = _SubCategoryModel;

  factory SubCategoryModel.fromJson(Map<String, dynamic> json) => _$SubCategoryModelFromJson(json);
}