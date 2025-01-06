import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/scheme_model.dart';

part 'scheme_state.freezed.dart';

@freezed
class SchemeState with _$SchemeState {
  const factory SchemeState.loading(List<SchemeModel> schemeModel) =_Loading;
  const factory SchemeState.content(List<SchemeModel> schemeModel) =_Content;
  const factory SchemeState.success(List<SchemeModel> schemeModel) =_Success;
  const factory SchemeState.failed(List <SchemeModel> schemeModel, message) = _Failed;

  factory SchemeState.initial() => const SchemeState.content([]);
}