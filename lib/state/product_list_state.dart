import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/product_list_model.dart';

part 'product_list_state.freezed.dart';

@freezed
class ProductListState with _$ProductListState {
  const factory ProductListState.loading(List<ProductListModel> productListModel) =_Loading;
  const factory ProductListState.content(List<ProductListModel> productListModel) =_Content;
  const factory ProductListState.success(List<ProductListModel> productListModel) =_Success;
  const factory ProductListState.failed(List<ProductListModel> productListModel, message) = _Failed;

  factory ProductListState.initial() => const ProductListState.content([]);
}
