import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/add_to_cart_model.dart';

part 'add_to_cart_state.freezed.dart';

@freezed
class AddToCartState with _$AddToCartState {
  const factory AddToCartState.loading(AddToCartModel addToCartModel) = _Loading;
  const factory AddToCartState.content(AddToCartModel addToCartModel) = _Content;
  const factory AddToCartState.success(AddToCartModel addToCartModel, String? message) = _Success;
  const factory AddToCartState.failed(AddToCartModel addToCartModel, String message) = _Failed;

  factory AddToCartState.initial() => const AddToCartState.content(AddToCartModel());
}