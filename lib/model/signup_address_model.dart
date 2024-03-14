import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_address_model.g.dart';
part 'signup_address_model.freezed.dart';

@freezed
class SignupAddressModel with _$SignupAddressModel{
  const factory SignupAddressModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default("") String address,
  }) = _SignupAddressModel;

  factory SignupAddressModel.fromJson(Map<String, dynamic> json) => _$SignupAddressModelFromJson(json);
}