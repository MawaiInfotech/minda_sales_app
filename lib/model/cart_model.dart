import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_list_model.dart';

part 'cart_model.g.dart';
part 'cart_model.freezed.dart';

@freezed
class CartModel with _$CartModel{
  const factory CartModel({
    @JsonKey(name: "totalAmount") @Default("") String totalAmount,
    @Default(<CartListModel> []) List<CartListModel> data,
  }) = _CartModel;

  factory CartModel.fromJson(Map<String, dynamic> json) => _$CartModelFromJson(json);
}