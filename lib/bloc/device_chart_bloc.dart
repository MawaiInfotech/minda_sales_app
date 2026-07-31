import 'package:flutter_bloc/flutter_bloc.dart';
import '../error/api_error.dart';
import '../services/iot_service.dart';
import '../state/device_chart_state.dart';

class DeviceChartBloc extends Cubit<DeviceChartState>{
  DeviceChartBloc(this.iotService) : super(DeviceChartState.initial());

  final IotService iotService;

  Future<void> init(String machineId,String filter)async{
    emit(DeviceChartState.loading(state.deviceChartModel));
    try{
      final deviceChart = await iotService.getDeviceChartData(machineId, filter);
      emit(DeviceChartState.content(deviceChart!));
    }on ApiError catch(error){
      emit(DeviceChartState.failed(state.deviceChartModel,  error.message));
    }
  }
}