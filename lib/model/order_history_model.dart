import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_history_model.g.dart';
part 'order_history_model.freezed.dart';

@freezed
class OrderHistoryModel with _$OrderHistoryModel {
  const factory OrderHistoryModel({
    @JsonKey(name: "order_no") @Default("") String orderNo,
    @JsonKey(name: "order_date") @Default("") String orderDate,
    @JsonKey(name: "customer_code") @Default("") String custCode,
    @JsonKey(name: "totalAmount") @Default("") String totalAmount,
    @JsonKey(name: "customer_name") @Default("") String custName,
    @JsonKey(name: "order_status") @Default("") String orderStatus,
    @JsonKey(name: "schemeflag") @Default("") String schemeflag,
  }) = _OrderHistoryModel;

  factory OrderHistoryModel.fromJson(Map<String, dynamic> json) => _$OrderHistoryModelFromJson(json);
}