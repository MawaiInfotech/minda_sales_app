import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist_view_model.g.dart';
part 'wishlist_view_model.freezed.dart';

@freezed
class WishlistViewModel with _$WishlistViewModel{
  const factory WishlistViewModel({
    @JsonKey(name: "id") @Default(0) int id,
    @JsonKey(name: "part") @Default("") String part,
    @JsonKey(name: "schemflag") @Default("") String schemflag,
    @JsonKey(name: "scheme_id") @Default("") String schemeid,
    @JsonKey(name: "schemremark") @Default("") String schemremark,
    @JsonKey(name: "part_no") @Default("") String partNo,
    @JsonKey(name: "description") @Default("") String description,
    @JsonKey(name: "hsn") @Default("") String hsn,
    @JsonKey(name: "category") @Default("") String category,
    @JsonKey(name: "sub_category") @Default("") String subCategory,
    @JsonKey(name: "segment") @Default("") String segment,
    @JsonKey(name: "oem") @Default("") String oem,
    @JsonKey(name: "model") @Default("") String model,
    @JsonKey(name: "moq") @Default("") String moq,
    @JsonKey(name: "image") @Default("") String image,
    @JsonKey(name: "main_price") @Default("") String mainPrice,
    @JsonKey(name: "type") @Default("") String type,
  }) = _WishlistViewModel;

  factory WishlistViewModel.fromJson(Map<String, dynamic> json) => _$WishlistViewModelFromJson(json);
}