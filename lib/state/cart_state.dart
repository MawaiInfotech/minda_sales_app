import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_model.dart';

part 'cart_state.freezed.dart';

@freezed
class CartState with _$CartState {
  const factory CartState.loading(List<CartModel> cartModel) =_Loading;
  const factory CartState.content(List<CartModel> cartModel) =_Content;
  const factory CartState.success(List<CartModel> cartModel) =_Success;
  const factory CartState.failed(List<CartModel> cartModel, message) = _Failed;

  factory CartState.initial() => const CartState.content([]);
}
