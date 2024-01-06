import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_form.freezed.dart';

@freezed
class LoginForm with _$LoginForm{
  const factory LoginForm({
  @JsonKey(name: 'user_id')  @Default('') String userId,
    @Default('') String user_pass,
  @Default(false) bool shouldRemember,
  @Default({}) Map<String, String?> errors
}) = _LoginForm;
}