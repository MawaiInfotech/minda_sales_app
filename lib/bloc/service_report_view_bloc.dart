import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/popup_detail_state.dart';
import 'package:minda_sales/state/service_report_view_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';
import '../services/homepage_service.dart';


class ServiceReportViewBloc extends Cubit<ServiceReportViewState>{
  ServiceReportViewBloc(this.serviceReportService, ): super(ServiceReportViewState.initial());

  late ServiceReportService serviceReportService;
  Future<void> init(String id)async{
    emit(ServiceReportViewState.loading(state.serviceReportListModel));
    try{
      final data = await serviceReportService.getServiceReportDetail(id);
      emit(ServiceReportViewState.content(data!));
    }on ApiError catch(error){
      emit(ServiceReportViewState.failed(state.serviceReportListModel,  error.message));
    }
  }
}