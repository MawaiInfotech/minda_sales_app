import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_list_model.dart';
import 'package:minda_sales/model/order_details_list_model.dart';

part 'order_details_model.g.dart';
part 'order_details_model.freezed.dart';

@freezed
class OrderDetailsModel with _$OrderDetailsModel{
  const factory OrderDetailsModel({
    @JsonKey(name: "order_no") @Default("") String orderNo,
    @JsonKey(name: "order_date") @Default("") String orderDate,
    @JsonKey(name: "customer_code") @Default("") String custCode,
    @JsonKey(name: "bill_addr") @Default("") String billingAddress,
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "order_status") @Default("") String orderStatus,
    @JsonKey(name: "totalAmount") @Default(0.0) double totalAmount,
    @Default(<OrderDetailsListModel> []) List<OrderDetailsListModel> data,
  }) = _OrderDetailsModel;

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) => _$OrderDetailsModelFromJson(json);
}