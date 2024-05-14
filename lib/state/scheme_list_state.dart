import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/scheme_list_model.dart';
part 'scheme_list_state.freezed.dart';

@freezed
class SchemeListState with _$SchemeListState {
  const factory SchemeListState.loading(List<SchemeListModel> schemeListModel) =_Loading;
  const factory SchemeListState.content(List<SchemeListModel> schemeListModel) =_Content;
  const factory SchemeListState.success(List<SchemeListModel> schemeListModel) =_Success;
  const factory SchemeListState.failed(List< SchemeListModel> schemeListModel, message) = _Failed;

  factory SchemeListState.initial() => const SchemeListState.content([]);
}
