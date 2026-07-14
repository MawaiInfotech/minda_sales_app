import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/forget_password_service.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/otp_verify_state.dart';

import '../error/api_error.dart';


class SendHappyCodeBloc extends Cubit<OtpVerifyState>{
  SendHappyCodeBloc(this.serviceReportService): super(OtpVerifyState.initial());

  ServiceReportService serviceReportService;

  Future<void> init(String id)async{
    try{
      emit(OtpVerifyState.loading(state.otpVerifyModel));
      final message = await serviceReportService.sendHappyCode(id);
      emit(OtpVerifyState.success(state.otpVerifyModel, message));
    }on ApiError catch(error){
      emit(OtpVerifyState.failed(state.otpVerifyModel,  error.message));
    }
  }
}