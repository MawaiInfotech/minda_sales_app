import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_list_model.g.dart';
part 'product_list_model.freezed.dart';

@freezed
class ProductListModel with _$ProductListModel{
  const factory ProductListModel({
    @JsonKey(name: "part_no") @Default("") String partNo,
    @JsonKey(name: "description") @Default("") String description,
    @JsonKey(name: "hsn") @Default("") String hsn,
    @JsonKey(name: "category") @Default("") String category,
    @JsonKey(name: "sub_category") @Default("") String subCategory,
    @JsonKey(name: "segment") @Default("") String segment,
    @JsonKey(name: "sub_segment") @Default("") String subSegment,
    @JsonKey(name: "oem") @Default("") String oem,
    @JsonKey(name: "model") @Default("") String model,
    @JsonKey(name: "moq") @Default("") String moq,
    @JsonKey(name: "image") @Default("") String image,
    @JsonKey(name: "image_path") @Default("") String imagePath,
    @JsonKey(name: "schemflag") @Default("") String schemflag,
    @JsonKey(name: "scheme_id") @Default("") String schemeid,
    @JsonKey(name: "schemremark") @Default("") String schemremark,
    @JsonKey(name: "main_price") @Default("") String mainPrice,
    @JsonKey(name: "special_offer") @Default("") String specialOffer,
    @JsonKey(name: "wishliststatus") @Default(false) bool wishlistStatus,
  }) = _ProductListModel;

  factory ProductListModel.fromJson(Map<String, dynamic> json) => _$ProductListModelFromJson(json);
}