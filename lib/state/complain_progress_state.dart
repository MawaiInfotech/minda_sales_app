import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/complain_progress_model.dart';

part 'complain_progress_state.freezed.dart';

@freezed
class ComplainProgressState with _$ComplainProgressState {
  const factory ComplainProgressState.loading(List<ComplainProgressModel> complainProgressModel) =_Loading;
  const factory ComplainProgressState.content(List<ComplainProgressModel> complainProgressModel) =_Content;
  const factory ComplainProgressState.success(List<ComplainProgressModel> complainProgressModel) =_Success;
  const factory ComplainProgressState.failed(List< ComplainProgressModel> complainProgressModel, message) = _Failed;

  factory ComplainProgressState.initial() => const ComplainProgressState.content([]);
}
