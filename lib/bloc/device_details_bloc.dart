import 'package:flutter_bloc/flutter_bloc.dart';
import '../error/api_error.dart';
import '../services/iot_service.dart';
import '../state/device_details_state.dart';

class DeviceDetailsBloc extends Cubit<DeviceDetailsState>{
  DeviceDetailsBloc(this.iotService) : super(DeviceDetailsState.initial());

  final IotService iotService;

  Future<void> init(String machineId)async{
    emit(DeviceDetailsState.loading(state.deviceDetailsModel));
    try{
      final deviceDetails = await iotService.getDeviceDetails(machineId);
      emit(DeviceDetailsState.content(deviceDetails!));
    }on ApiError catch(error){
      emit(DeviceDetailsState.failed(state.deviceDetailsModel,  error.message));
    }
  }
}