import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_employee_list_model.dart';

part 'cart_employee_list_state.freezed.dart';

@freezed
class CartEmployeeListState with _$CartEmployeeListState {
  const factory CartEmployeeListState.loading(List<CartEmployeeListModel> cartEmployeeListModel) =_Loading;
  const factory CartEmployeeListState.content(List<CartEmployeeListModel> cartEmployeeListModel) =_Content;
  const factory CartEmployeeListState.success(List<CartEmployeeListModel> cartEmployeeListModel) =_Success;
  const factory CartEmployeeListState.failed(List<CartEmployeeListModel> cartEmployeeListModel, message) = _Failed;

  factory CartEmployeeListState.initial() => const CartEmployeeListState.content([]);
}
