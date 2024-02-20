import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/report_history_model.dart';

part 'report_history_state.freezed.dart';

@freezed
class ReportHistoryState with _$ReportHistoryState {
  const factory ReportHistoryState.loading(List<ReportHistoryModel> reportHistoryModel) =_Loading;
  const factory ReportHistoryState.content(List<ReportHistoryModel> reportHistoryModel) =_Content;
  const factory ReportHistoryState.success(List<ReportHistoryModel> reportHistoryModel) =_Success;
  const factory ReportHistoryState.failed(List<ReportHistoryModel> reportHistoryModel, message) = _Failed;

  factory ReportHistoryState.initial() => const ReportHistoryState.content([]);
}
