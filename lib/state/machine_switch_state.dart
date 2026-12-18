import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/machine_switch_model.dart';

part 'machine_switch_state.freezed.dart';

@freezed
class MachineSwitchState with _$MachineSwitchState {
  const factory MachineSwitchState.loading(MachineSwitchModel machineSwitchModel) = _Loading;
  const factory MachineSwitchState.content(MachineSwitchModel machineSwitchModel) = _Content;
  const factory MachineSwitchState.success(MachineSwitchModel machineSwitchModel, String? message) = _Success;
  const factory MachineSwitchState.failed( MachineSwitchModel machineSwitchModel, String message) = _Failed;

  factory MachineSwitchState.initial() => const MachineSwitchState.content(MachineSwitchModel());
}