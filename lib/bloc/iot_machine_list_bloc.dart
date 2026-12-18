import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/state/iot_machine_list_state.dart';
import '../error/api_error.dart';
import '../services/iot_service.dart';

class IotMachineListBloc extends Cubit<IotMachineListState>{
  IotMachineListBloc(this.iotService,) : super(IotMachineListState.initial());

   IotService iotService;

  Future<void> init(String dealerId,String lsId)async{
    emit(IotMachineListState.loading(state.iotMachineListModel));
    try{

      final iotMachineList = await iotService.getIotMachineList(dealerId, lsId);
      emit(IotMachineListState.content(iotMachineList));
    }on ApiError catch(error){
      emit(IotMachineListState.failed(state.iotMachineListModel,  error.message));
    }
  }
}