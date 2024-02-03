import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/forget_password_model.dart';

part 'forget_password_state.freezed.dart';

@freezed
class ForgetPasswordState with _$ForgetPasswordState {
  const factory ForgetPasswordState.loading(ForgetPasswordModel forgetPasswordModel) = _Loading;
  const factory ForgetPasswordState.content(ForgetPasswordModel forgetPasswordModel) = _Content;
  const factory ForgetPasswordState.success(ForgetPasswordModel forgetPasswordModel, String? message) = _Success;
  const factory ForgetPasswordState.failed(ForgetPasswordModel forgetPasswordModel, String message) = _Failed;

  factory ForgetPasswordState.initial() => const ForgetPasswordState.content(ForgetPasswordModel());
}