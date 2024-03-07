import 'package:freezed_annotation/freezed_annotation.dart';

part 'pending_qty_model.g.dart';
part 'pending_qty_model.freezed.dart';

@freezed
class PendingQtyModel with _$PendingQtyModel{
  const factory PendingQtyModel({
    @JsonKey(name: "order_no") @Default("") String orderNo,
    @JsonKey(name: "order_dt") @Default("") String orderDate,
    @JsonKey(name: "prod_cd") @Default("") String productCode,
    @JsonKey(name: "prod_name") @Default("") String productName,
    @JsonKey(name: "ord_qty") @Default("") String orderQty,
    @JsonKey(name: "inv_qty") @Default("") String invoiceQty,
    @JsonKey(name: "bal_qty") @Default("") String balanceQty,
  }) = _PendingQtyModel;

  factory PendingQtyModel.fromJson(Map<String, dynamic> json) => _$PendingQtyModelFromJson(json);
}