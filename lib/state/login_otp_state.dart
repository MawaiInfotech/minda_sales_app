import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/login_otp_model.dart';

part 'login_otp_state.freezed.dart';

@freezed
class LoginOtpState with _$LoginOtpState {
  const factory LoginOtpState.loading(LoginOTPModel loginOTPModel) = _Loading;
  const factory LoginOtpState.content(LoginOTPModel loginOTPModel) = _Content;
  const factory LoginOtpState.success(LoginOTPModel loginOTPModel, String? message) = _Success;
  const factory LoginOtpState.failed(LoginOTPModel loginOTPModel, String message) =
  _Failed;

  factory LoginOtpState.initial() => const LoginOtpState.content(LoginOTPModel());
}