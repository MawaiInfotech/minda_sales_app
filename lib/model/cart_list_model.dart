import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_list_model.g.dart';
part 'cart_list_model.freezed.dart';

@freezed
class CartListModel with _$CartListModel{
  const factory CartListModel({
    @JsonKey(name: "cart_no") @Default(0) int cartNo,
    @JsonKey(name: "product_code") @Default("") String productCode,
    @JsonKey(name: "description") @Default("") String description,
    @JsonKey(name: "quantity") @Default("") String quantity,
    @JsonKey(name: "rate") @Default("") String rate,
    @JsonKey(name: "ammount") @Default("") String ammount,
    @JsonKey(name: "moq") @Default("") String moq,
    @JsonKey(name: "cust_code") @Default("") String custCode,
    @JsonKey(name: "net_rate") @Default("") String netRate,
    @JsonKey(name: "order_dt") @Default("") String orderDate,
    @JsonKey(name: "lead_time") @Default("") String leadTime,
    @JsonKey(name: "emp_cd") @Default("") String empCode,
    @JsonKey(name: "cart_date") @Default("") String cartDate,
    @JsonKey(name: "dis_amt") @Default("") String dis_amt,
    @JsonKey(name: "schmeapply") @Default("") String schmeapply,
    @JsonKey(name: "schm_remark") @Default("") String schemeRemark,
    @JsonKey(name: "image_path") @Default("") String imagePath,
  }) = _CartListModel;

  factory CartListModel.fromJson(Map<String, dynamic> json) => _$CartListModelFromJson(json);
}