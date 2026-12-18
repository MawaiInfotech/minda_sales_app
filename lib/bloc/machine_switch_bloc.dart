import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/iot_service.dart';
import 'package:minda_sales/state/machine_switch_state.dart';

import '../error/api_error.dart';


class MachineSwitchBloc extends Cubit<MachineSwitchState>{
  MachineSwitchBloc(this.iotService): super(MachineSwitchState.initial());

  IotService iotService;

  Future<void> init(String deviceId, String switchStatus)async{
    try{
      emit(MachineSwitchState.loading(state.machineSwitchModel));
      final message = await iotService.switchMachine(deviceId, switchStatus);
      emit(MachineSwitchState.success(state.machineSwitchModel, message));
    }on ApiError catch(error){
      emit(MachineSwitchState.failed(state.machineSwitchModel,  error.message));
    }
  }
}