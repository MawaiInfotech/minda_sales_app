import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_category_model.g.dart';
part 'customer_category_model.freezed.dart';

@freezed
class CustomerCategoryModel with _$CustomerCategoryModel{
  const factory CustomerCategoryModel({
    @JsonKey(name: "cust_grp_desc") @Default("") String cust_grp_desc,
  }) = _CustomerCategoryModel;

  factory CustomerCategoryModel.fromJson(Map<String, dynamic> json) => _$CustomerCategoryModelFromJson(json);
}