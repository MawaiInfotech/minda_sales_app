import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/login_form.dart';
import '../model/login_model.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState{
  const factory LoginState.loading(LoginForm loginModel) = _Loading;
  const factory LoginState.content(LoginForm loginModel) = _Content;
  const factory LoginState.success(LoginForm loginModel) = _Success;
  const factory LoginState.failed(LoginForm loginModel, String message) = _Failed;

  factory LoginState.initial() => const LoginState.content(LoginForm());
}