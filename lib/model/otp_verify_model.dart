import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_verify_model.g.dart';
part 'otp_verify_model.freezed.dart';

@freezed
class OtpVerifyModel with _$OtpVerifyModel{
  const factory OtpVerifyModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _OtpVerifyModel;

  factory OtpVerifyModel.fromJson(Map<String, dynamic> json) => _$OtpVerifyModelFromJson(json);
}