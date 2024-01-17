import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_model.dart';

part 'cart_state.freezed.dart';

@freezed
class CartState with _$CartState {
  const factory CartState.loading(CartModel cartModel) =_Loading;
  const factory CartState.content(CartModel cartModel) =_Content;
  const factory CartState.success(CartModel cartModel) =_Success;
  const factory CartState.failed(CartModel cartModel, message) = _Failed;

  factory CartState.initial() => const CartState.content(CartModel());
}
