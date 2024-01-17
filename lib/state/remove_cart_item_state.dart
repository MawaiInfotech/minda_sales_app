import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/remove_cart_item_model.dart';

part 'remove_cart_item_state.freezed.dart';

@freezed
class RemoveCartItemState with _$RemoveCartItemState {
  const factory RemoveCartItemState.loading(RemoveCartItemModel removeCartItemModel) = _Loading;
  const factory RemoveCartItemState.content(RemoveCartItemModel removeCartItemModel) = _Content;
  const factory RemoveCartItemState.success(RemoveCartItemModel removeCartItemModel, String? message) = _Success;
  const factory RemoveCartItemState.failed(RemoveCartItemModel removeCartItemModel, String message) = _Failed;

  factory RemoveCartItemState.initial() => const RemoveCartItemState.content(RemoveCartItemModel());
}