import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/report_history_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';

class ReportHistoryBloc extends Cubit<ReportHistoryState>{
  ReportHistoryBloc(this.locationService,) : super(ReportHistoryState.initial());

  final LocationService locationService;

  void init(String empCode, String type, String fromDate, String toDate)async{
    emit(ReportHistoryState.loading(state.reportHistoryModel));
    try{
      final reportHistoryList = await locationService.getReportHistoryData(token, userCode, empCode,type, fromDate, toDate);
      emit(ReportHistoryState.content(reportHistoryList));
    }on ApiError catch(error){
      emit(ReportHistoryState.failed(state.reportHistoryModel,  error.message));
    }
  }
}