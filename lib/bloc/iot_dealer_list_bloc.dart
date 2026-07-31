import 'package:flutter_bloc/flutter_bloc.dart';
import '../error/api_error.dart';
import '../services/iot_service.dart';
import '../state/iot_dealer_list_state.dart';

class IotDealerListBloc extends Cubit<IotDealerListState>{
  IotDealerListBloc(this.iotService,) : super(IotDealerListState.initial());

  IotService iotService;

  Future<void> init()async{
    emit(IotDealerListState.loading(state.iotDealerListModel));
    try{

      final iotDealerList = await iotService.getIotDealerList();
      emit(IotDealerListState.content(iotDealerList));
    }on ApiError catch(error){
      emit(IotDealerListState.failed(state.iotDealerListModel,  error.message));
    }
  }
}