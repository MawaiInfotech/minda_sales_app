import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/signup_model.dart';

part 'signup_state.freezed.dart';

@freezed
class SignupState with _$SignupState {
  const factory SignupState.loading(SignupModel signupModel) = _Loading;
  const factory SignupState.content(SignupModel signupModel) = _Content;
  const factory SignupState.success(SignupModel signupModel, String? message) = _Success;
  const factory SignupState.failed(SignupModel signupModel, String message) = _Failed;

  factory SignupState.initial() => const SignupState.content(SignupModel());
}