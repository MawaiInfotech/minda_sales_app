import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/profile_state.dart';

import '../error/api_error.dart';
import '../prefbox.dart';


class ServiceUserDataBloc extends Cubit<ProfileState>{
  ServiceUserDataBloc(this.serviceReportService,): super(ProfileState.initial());

  ServiceReportService serviceReportService;

  Future<void> init(String custId)async{
    try{

      emit(ProfileState.loading(state.profileModel));
      final message = await serviceReportService.getUserData(custId);
      emit(ProfileState.content(message!));
    }on ApiError catch(error){
      emit(ProfileState.failed(state.profileModel,  error.message));
    }
  }
}