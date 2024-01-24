import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/order_details_model.dart';

part 'order_details_state.freezed.dart';

@freezed
class OrderDetailsState with _$OrderDetailsState {
  const factory OrderDetailsState.loading(OrderDetailsModel orderDetailsModel) =_Loading;
  const factory OrderDetailsState.content(OrderDetailsModel orderDetailsModel) =_Content;
  const factory OrderDetailsState.success(OrderDetailsModel orderDetailsModel) =_Success;
  const factory OrderDetailsState.failed(OrderDetailsModel orderDetailsModel, message) = _Failed;

  factory OrderDetailsState.initial() => const OrderDetailsState.content(OrderDetailsModel());
}
