import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/popup_media_model.dart';

part 'popup_detail_model.g.dart';
part 'popup_detail_model.freezed.dart';

@freezed
class PopUpDetailModel with _$PopUpDetailModel {
  const factory PopUpDetailModel({
    @JsonKey(name: "status") @Default(false) bool status,
    @JsonKey(name: "message") @Default("") String message,
    @JsonKey(name: "part_no") @Default("") String partNo,
    @JsonKey(name: "prod_type") @Default("") String productType,
    @JsonKey(name: "description") @Default("") String description,
    @JsonKey(name: "main_price") @Default("") String mainPrice,
    @JsonKey(name: "image") @Default("") String image,
    @Default(<PopupMediaModel> []) List<PopupMediaModel> data,
  }) = _PopUpDetailModel;

  factory PopUpDetailModel.fromJson(Map<String, dynamic> json) => _$PopUpDetailModelFromJson(json);
}