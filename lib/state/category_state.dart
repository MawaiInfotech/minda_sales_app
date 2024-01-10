import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/category_model.dart';

part 'category_state.freezed.dart';

@freezed
class CategoryState with _$CategoryState {
  const factory CategoryState.loading(List<CategoryModel> categoryModel) =
      _Loading;

  const factory CategoryState.content(List<CategoryModel> categoryModel) =
      _Content;

  const factory CategoryState.success(List<CategoryModel> categoryModel) =
      _Success;

  const factory CategoryState.failed(
      List<CategoryModel> categoryModel, message) = _Failed;

  factory CategoryState.initial() => const CategoryState.content([]);
}
