import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_address_model.dart';

part 'cart_address_state.freezed.dart';

@freezed
class CartAddressState with _$CartAddressState {
  const factory CartAddressState.loading(CartAddressModel cartAddressModel) = _Loading;
  const factory CartAddressState.content(CartAddressModel cartAddressModel) = _Content;
  const factory CartAddressState.success(CartAddressModel cartAddressModel) = _Success;
  const factory CartAddressState.failed( CartAddressModel cartAddressModel, String message) = _Failed;

  factory CartAddressState.initial() => const CartAddressState.content(CartAddressModel());
}