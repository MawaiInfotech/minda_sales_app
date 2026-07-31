import 'package:flutter_bloc/flutter_bloc.dart';
import '../error/api_error.dart';
import '../services/iot_service.dart';
import '../state/device_info_state.dart';

class DeviceInfoBloc extends Cubit<DeviceInfoState>{
  DeviceInfoBloc(this.iotService) : super(DeviceInfoState.initial());

  final IotService iotService;

  Future<void> init(String machineId)async{
    emit(DeviceInfoState.loading(state.deviceInfoModel));
    try{
      final deviceInfo = await iotService.getDeviceInfo(machineId);
      emit(DeviceInfoState.content(deviceInfo!));
    }on ApiError catch(error){
      emit(DeviceInfoState.failed(state.deviceInfoModel,  error.message));
    }
  }
}