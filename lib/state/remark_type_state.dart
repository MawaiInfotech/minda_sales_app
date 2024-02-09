import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/remark_type_model.dart';

part 'remark_type_state.freezed.dart';

@freezed
class RemarkTypeState with _$RemarkTypeState {
  const factory RemarkTypeState.loading(List<RemarkTypeModel> remarkTypeModel) =_Loading;
  const factory RemarkTypeState.content(List<RemarkTypeModel> remarkTypeModel) =_Content;
  const factory RemarkTypeState.success(List<RemarkTypeModel> remarkTypeModel) =_Success;
  const factory RemarkTypeState.failed(List<RemarkTypeModel> remarkTypeModel, message) = _Failed;

  factory RemarkTypeState.initial() => const RemarkTypeState.content([]);
}
