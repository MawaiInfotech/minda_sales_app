import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/update_order_item_model.dart';

part 'update_order_item_state.freezed.dart';

@freezed
class UpdateOrderItemState with _$UpdateOrderItemState {
  const factory UpdateOrderItemState.loading(UpdateOrderItemModel updateOrderItemModel) = _Loading;
  const factory UpdateOrderItemState.content(UpdateOrderItemModel updateOrderItemModel) = _Content;
  const factory UpdateOrderItemState.success(UpdateOrderItemModel updateOrderItemModel, String? message) = _Success;
  const factory UpdateOrderItemState.failed(UpdateOrderItemModel updateOrderItemModel, String message) = _Failed;

  factory UpdateOrderItemState.initial() => const UpdateOrderItemState.content(UpdateOrderItemModel());
}