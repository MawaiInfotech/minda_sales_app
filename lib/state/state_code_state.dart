import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/state_code_model.dart';

part 'state_code_state.freezed.dart';

@freezed
class StateCodeState with _$StateCodeState {
  const factory StateCodeState.loading(List<StateCodeModel> stateCodeModel) =_Loading;
  const factory StateCodeState.content(List<StateCodeModel> stateCodeModel) =_Content;
  const factory StateCodeState.success(List<StateCodeModel> stateCodeModel) =_Success;
  const factory StateCodeState.failed(List<StateCodeModel> stateCodeModel, message) = _Failed;

  factory StateCodeState.initial() => const StateCodeState.content([]);
}
