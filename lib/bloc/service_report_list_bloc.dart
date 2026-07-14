import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/city_list_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';
import '../services/service_report_service.dart';
import '../state/service_report_list_state.dart';

class ServiceReportListBloc extends Cubit<ServiceReportListState>{
  ServiceReportListBloc(this.serviceReportService,) : super(ServiceReportListState.initial());

  ServiceReportService serviceReportService;
  Future<void> init()async{
    emit(ServiceReportListState.loading(state.serviceReportListModel));
    try{
      //   final token = loginService.getCurrentUser?.token;
      final serviceReportList = await serviceReportService.getServiceReportList();
      emit(ServiceReportListState.content(serviceReportList));
    }on ApiError catch(error){
      emit(ServiceReportListState.failed(state.serviceReportListModel,  error.message));
    }
  }
}