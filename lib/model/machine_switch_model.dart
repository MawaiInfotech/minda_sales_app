import 'package:freezed_annotation/freezed_annotation.dart';

part 'machine_switch_model.g.dart';
part 'machine_switch_model.freezed.dart';

@freezed
class MachineSwitchModel with _$MachineSwitchModel{
  const factory MachineSwitchModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _MachineSwitchModel;

  factory MachineSwitchModel.fromJson(Map<String, dynamic> json) => _$MachineSwitchModelFromJson(json);
}