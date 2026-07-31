import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/complain_subtype_state.dart';
import '../error/api_error.dart';

class FurtherActionBloc extends Cubit<ComplainSubtypeState> {
  FurtherActionBloc(this.serviceReportService)
      : super(ComplainSubtypeState.initial());

  final ServiceReportService serviceReportService;

  Future<void> init(String type) async {
    emit(ComplainSubtypeState.loading(state.complainSubtypeModel));
    try {
      final subType = await serviceReportService.getVisitTypeData(type);
      emit(ComplainSubtypeState.content(subType));
    } on ApiError catch (error) {
      emit(ComplainSubtypeState.failed(
          state.complainSubtypeModel, error.message));
    }
  }
}