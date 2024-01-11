import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/sub_category_model.dart';

part 'sub_category_state.freezed.dart';

@freezed
class SubCategoryState with _$SubCategoryState {
  const factory SubCategoryState.loading(List<SubCategoryModel> subCategoryModel) =_Loading;
  const factory SubCategoryState.content(List<SubCategoryModel> subCategoryModel) =_Content;
  const factory SubCategoryState.success(List<SubCategoryModel> subCategoryModel) =_Success;
  const factory SubCategoryState.failed(List<SubCategoryModel> subCategoryModel, message) = _Failed;

  factory SubCategoryState.initial() => const SubCategoryState.content([]);
}
