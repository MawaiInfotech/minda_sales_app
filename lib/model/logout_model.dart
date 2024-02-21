import 'package:freezed_annotation/freezed_annotation.dart';

part 'logout_model.g.dart';
part 'logout_model.freezed.dart';

@freezed
class LogoutModel with _$LogoutModel{
  const factory LogoutModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _LogoutModel;

  factory LogoutModel.fromJson(Map<String, dynamic> json) => _$LogoutModelFromJson(json);
}