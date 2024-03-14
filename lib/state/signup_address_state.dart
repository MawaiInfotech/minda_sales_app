import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/signup_address_model.dart';

part 'signup_address_state.freezed.dart';

@freezed
class SignupAddressState with _$SignupAddressState {
  const factory SignupAddressState.loading(SignupAddressModel signupAddressModel) = _Loading;
  const factory SignupAddressState.content(SignupAddressModel signupAddressModel) = _Content;
  const factory SignupAddressState.success(SignupAddressModel signupAddressModel) = _Success;
  const factory SignupAddressState.failed( SignupAddressModel signupAddressModel, String message) = _Failed;

  factory SignupAddressState.initial() => const SignupAddressState.content(SignupAddressModel());
}