import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/order_confirm_model.dart';

part 'order_confirm_state.freezed.dart';

@freezed
class OrderConfirmState with _$OrderConfirmState {
  const factory OrderConfirmState.loading(OrderConfirmModel orderConfirmModel) = _Loading;
  const factory OrderConfirmState.content(OrderConfirmModel orderConfirmModel) = _Content;
  const factory OrderConfirmState.success(OrderConfirmModel orderConfirmModel, String? message) = _Success;
  const factory OrderConfirmState.failed(OrderConfirmModel orderConfirmModel, String message) = _Failed;

  factory OrderConfirmState.initial() => const OrderConfirmState.content(OrderConfirmModel());
}