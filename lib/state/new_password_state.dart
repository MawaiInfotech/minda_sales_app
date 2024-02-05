import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/new_password_model.dart';

part 'new_password_state.freezed.dart';

@freezed
class NewPasswordState with _$NewPasswordState {
  const factory NewPasswordState.loading(NewPasswordModel newPasswordModel) = _Loading;
  const factory NewPasswordState.content(NewPasswordModel newPasswordModel) = _Content;
  const factory NewPasswordState.success(NewPasswordModel newPasswordModel, String? message) = _Success;
  const factory NewPasswordState.failed(NewPasswordModel newPasswordModel, String message) = _Failed;

  factory NewPasswordState.initial() => const NewPasswordState.content(NewPasswordModel());
}