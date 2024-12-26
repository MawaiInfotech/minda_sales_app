import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/expo_register_model.dart';

part 'expo_register_state.freezed.dart';

@freezed
class ExpoRegisterState with _$ExpoRegisterState {
  const factory ExpoRegisterState.loading(ExpoRegisterModel expoRegisterModel) =_Loading;
  const factory ExpoRegisterState.content(ExpoRegisterModel expoRegisterModel) =_Content;
  const factory ExpoRegisterState.success(ExpoRegisterModel expoRegisterModel, message) =_Success;
  const factory ExpoRegisterState.failed(ExpoRegisterModel expoRegisterModel, message) = _Failed;

  factory ExpoRegisterState.initial() => const ExpoRegisterState.content(ExpoRegisterModel());
}
