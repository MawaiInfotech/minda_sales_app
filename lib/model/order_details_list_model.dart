import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_details_list_model.g.dart';
part 'order_details_list_model.freezed.dart';

@freezed
class OrderDetailsListModel with _$OrderDetailsListModel {
  const factory OrderDetailsListModel({
    @JsonKey(name: "product_code") @Default("") String productCode,
    @JsonKey(name: "description") @Default("") String description,
    @JsonKey(name: "quantity") @Default("") String quantity,
    @JsonKey(name: "rate") @Default("") String rate,
    @JsonKey(name: "ammount") @Default("") String amount,
    @JsonKey(name: "line_id") @Default("") String lineId,
    @JsonKey(name: "moq") @Default("") String moq,
    @JsonKey(name: "discount") @Default("") String discount,
    @JsonKey(name: "schm_type") @Default("") String schm_type,
    @JsonKey(name: "schm_remark") @Default("") String schemeRemark,
    @JsonKey(name: "imagepath") @Default("") String imagePath,
  }) = _OrderDetailsListModel;

  factory OrderDetailsListModel.fromJson(Map<String, dynamic> json) => _$OrderDetailsListModelFromJson(json);
}