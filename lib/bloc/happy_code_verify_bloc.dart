import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/forget_password_service.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/otp_verify_state.dart';

import '../error/api_error.dart';


class HappyCodeVerifyBloc extends Cubit<OtpVerifyState>{
  HappyCodeVerifyBloc(this.serviceReportService): super(OtpVerifyState.initial());

  ServiceReportService serviceReportService;

  Future<void> init(String id,String otp)async{
    try{
      emit(OtpVerifyState.loading(state.otpVerifyModel));
      final message = await serviceReportService.happyCodeVerify(id, otp);
      emit(OtpVerifyState.success(state.otpVerifyModel, message));
    }on ApiError catch(error){
      emit(OtpVerifyState.failed(state.otpVerifyModel,  error.message));
    }
  }
}