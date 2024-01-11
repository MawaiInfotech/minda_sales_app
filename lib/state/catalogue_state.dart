import 'package:freezed_annotation/freezed_annotation.dart';
import '../model/catalogue_model.dart';

part 'catalogue_state.freezed.dart';

@freezed
class CatalogueState with _$CatalogueState {
  const factory CatalogueState.loading(List<CatalogueModel> catalogueModel) =_Loading;
  const factory CatalogueState.content(List<CatalogueModel> catalogueModel) =_Content;
  const factory CatalogueState.success(List<CatalogueModel> catalogueModel) =_Success;
  const factory CatalogueState.failed(List<CatalogueModel> catalogueModel, message) = _Failed;

  factory CatalogueState.initial() => const CatalogueState.content([]);
}
