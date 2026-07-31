import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/forget_password_service.dart';
import 'package:minda_sales/services/iot_service.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/otp_verify_state.dart';

import '../error/api_error.dart';


class AddDeviceBloc extends Cubit<OtpVerifyState>{
  AddDeviceBloc(this.iotService): super(OtpVerifyState.initial());

  IotService iotService;

  Future<void> init(String mainId,String serialNo, String deviceId, String machineType, String motorHealth,String fch, String bch, String dealerId)async{
    try{
      emit(OtpVerifyState.loading(state.otpVerifyModel));
      final message = await iotService.addDevice(mainId,serialNo, deviceId, machineType, motorHealth, fch, bch, dealerId);
      emit(OtpVerifyState.success(state.otpVerifyModel, message));
    }on ApiError catch(error){
      emit(OtpVerifyState.failed(state.otpVerifyModel,  error.message));
    }
  }
}