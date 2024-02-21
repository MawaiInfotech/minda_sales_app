import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/complain_history_model.dart';

part 'complain_history_state.freezed.dart';

@freezed
class ComplainHistoryState with _$ComplainHistoryState {
  const factory ComplainHistoryState.loading(List<ComplainHistoryModel> complainHistoryModel) =_Loading;
  const factory ComplainHistoryState.content(List<ComplainHistoryModel> complainHistoryModel) =_Content;
  const factory ComplainHistoryState.success(List<ComplainHistoryModel> complainHistoryModel) =_Success;
  const factory ComplainHistoryState.failed(List<ComplainHistoryModel> complainHistoryModel, message) = _Failed;

  factory ComplainHistoryState.initial() => const ComplainHistoryState.content([]);
}
