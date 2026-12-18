import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/iot_service.dart';
import '../error/api_error.dart';
import '../state/iot_analytics_tabledata_state.dart';

class IotAnalyticsTabledataBloc extends Cubit<IotAnalyticsTabledataState>{
  IotAnalyticsTabledataBloc(this.iotService) : super(IotAnalyticsTabledataState.initial());

  final IotService iotService;

  Future<void> init( String machineId, String fromDate, String toDate)async{
    emit(IotAnalyticsTabledataState.loading(state.model));
    try{
      final tableData = await iotService.getIotAnalyticsTabledata(machineId, fromDate, toDate);
      emit(IotAnalyticsTabledataState.content(tableData!));
    }on ApiError catch(error){
      emit(IotAnalyticsTabledataState.failed(state.model,  error.message));
    }
  }
}