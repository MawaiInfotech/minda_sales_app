import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/order_history_model.dart';

part 'order_history_state.freezed.dart';

@freezed
class OrderHistoryState with _$OrderHistoryState {
  const factory OrderHistoryState.loading(List<OrderHistoryModel> orderHistoryModel) =_Loading;
  const factory OrderHistoryState.content(List<OrderHistoryModel> orderHistoryModel) =_Content;
  const factory OrderHistoryState.success(List<OrderHistoryModel> orderHistoryModel) =_Success;
  const factory OrderHistoryState.failed(List<OrderHistoryModel> orderHistoryModel, message) = _Failed;

  factory OrderHistoryState.initial() => const OrderHistoryState.content([]);
}
