import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/complain_subtype_model.dart';

part 'complain_subtype_state.freezed.dart';

@freezed
class ComplainSubtypeState with _$ComplainSubtypeState {
  const factory ComplainSubtypeState.loading(List<ComplainSubtypeModel> complainSubtypeModel) =_Loading;
  const factory ComplainSubtypeState.content(List<ComplainSubtypeModel> complainSubtypeModel) =_Content;
  const factory ComplainSubtypeState.success(List<ComplainSubtypeModel> complainSubtypeModel) =_Success;
  const factory ComplainSubtypeState.failed(List< ComplainSubtypeModel> complainSubtypeModel, message) = _Failed;

  factory ComplainSubtypeState.initial() => const ComplainSubtypeState.content([]);
}
