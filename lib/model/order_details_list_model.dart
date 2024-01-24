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
  }) = _OrderDetailsListModel;

  factory OrderDetailsListModel.fromJson(Map<String, dynamic> json) => _$OrderDetailsListModelFromJson(json);
}