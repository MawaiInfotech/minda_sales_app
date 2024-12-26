import 'package:freezed_annotation/freezed_annotation.dart';

part 'expo_register_model.g.dart';
part 'expo_register_model.freezed.dart';

@freezed
class ExpoRegisterModel with _$ExpoRegisterModel{
  const factory ExpoRegisterModel({
    @JsonKey(name: "status") @Default("") String status,
    @JsonKey(name: "message") @Default("") String message,

  }) = _ExpoRegisterModel;

  factory ExpoRegisterModel.fromJson(Map<String, dynamic> json) => _$ExpoRegisterModelFromJson(json);
}