import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/report_history_state.dart';
import '../error/api_error.dart';

class ReportHistoryBloc extends Cubit<ReportHistoryState>{
  ReportHistoryBloc(this.locationService, this.loginService) : super(ReportHistoryState.initial());

  final LocationService locationService;

  LoginService loginService;

  void init(String empCode, String type, String fromDate, String toDate)async{
    emit(ReportHistoryState.loading(state.reportHistoryModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final userId = loginService.getCurrentUser?.userId;
      final reportHistoryList = await locationService.getReportHistoryData(token!, userId!, empCode,type, fromDate, toDate);
      emit(ReportHistoryState.content(reportHistoryList));
    }on ApiError catch(error){
      emit(ReportHistoryState.failed(state.reportHistoryModel,  error.message));
    }
  }
}