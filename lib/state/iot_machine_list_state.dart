import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/iot_machine_list_model.dart';

part 'iot_machine_list_state.freezed.dart';

@freezed
class IotMachineListState with _$IotMachineListState {
  const factory IotMachineListState.loading(List<IotMachineListModel> iotMachineListModel) =_Loading;
  const factory IotMachineListState.content(List<IotMachineListModel> iotMachineListModel) =_Content;
  const factory IotMachineListState.success(List<IotMachineListModel> iotMachineListModel) =_Success;
  const factory IotMachineListState.failed(List <IotMachineListModel> iotMachineListModel, message) = _Failed;

  factory IotMachineListState.initial() => const IotMachineListState.content([]);
}
