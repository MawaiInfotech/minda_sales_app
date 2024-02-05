import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/otp_verify_model.dart';

part 'otp_verify_state.freezed.dart';

@freezed
class OtpVerifyState with _$OtpVerifyState {
  const factory OtpVerifyState.loading(OtpVerifyModel otpVerifyModel) = _Loading;
  const factory OtpVerifyState.content(OtpVerifyModel otpVerifyModel) = _Content;
  const factory OtpVerifyState.success(OtpVerifyModel otpVerifyModel, String? message) = _Success;
  const factory OtpVerifyState.failed(OtpVerifyModel otpVerifyModel, String message) = _Failed;

  factory OtpVerifyState.initial() => const OtpVerifyState.content(OtpVerifyModel());
}