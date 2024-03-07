import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_count_model.dart';

part 'cart_count_state.freezed.dart';

@freezed
class CartCountState with _$CartCountState {
  const factory CartCountState.loading(CartCountModel cartCountModel) = _Loading;
  const factory CartCountState.content(CartCountModel cartCountModel) = _Content;
  const factory CartCountState.success(CartCountModel cartCountModel) = _Success;
  const factory CartCountState.failed( CartCountModel cartCountModel, String message) = _Failed;

  factory CartCountState.initial() => const CartCountState.content(CartCountModel());
}