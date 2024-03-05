import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/customer_category_model.dart';

part 'customer_category_state.freezed.dart';

@freezed
class CustomerCategoryState with _$CustomerCategoryState {
  const factory CustomerCategoryState.loading(List<CustomerCategoryModel> customerCategoryModel) =_Loading;
  const factory CustomerCategoryState.content(List<CustomerCategoryModel> customerCategoryModel) =_Content;
  const factory CustomerCategoryState.success(List<CustomerCategoryModel> customerCategoryModel) =_Success;
  const factory CustomerCategoryState.failed(List<CustomerCategoryModel> customerCategoryModel, message) = _Failed;

  factory CustomerCategoryState.initial() => const CustomerCategoryState.content([]);
}
