import 'package:freezed_annotation/freezed_annotation.dart';

part 'forget_password_model.g.dart';
part 'forget_password_model.freezed.dart';

@freezed
class ForgetPasswordModel with _$ForgetPasswordModel{
  const factory ForgetPasswordModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default("") String cust_code,
  }) = _ForgetPasswordModel;

  factory ForgetPasswordModel.fromJson(Map<String, dynamic> json) => _$ForgetPasswordModelFromJson(json);
}