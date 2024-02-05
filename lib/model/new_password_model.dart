import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_password_model.g.dart';
part 'new_password_model.freezed.dart';

@freezed
class NewPasswordModel with _$NewPasswordModel{
  const factory NewPasswordModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _NewPasswordModel;

  factory NewPasswordModel.fromJson(Map<String, dynamic> json) => _$NewPasswordModelFromJson(json);
}