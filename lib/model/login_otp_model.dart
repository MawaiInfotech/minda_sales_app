import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_otp_model.g.dart';
part 'login_otp_model.freezed.dart';

@freezed
class LoginOTPModel with _$LoginOTPModel{
  const factory LoginOTPModel({
    @Default("") String status,
    @Default("") String message,
  }) = _LoginOTPModel;

  factory LoginOTPModel.fromJson(Map<String, dynamic> json) => _$LoginOTPModelFromJson(json);
}