import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/state/remark_type_state.dart';
import '../error/api_error.dart';

class RemarkTypeBloc extends Cubit<RemarkTypeState>{
  RemarkTypeBloc(this.locationService) : super(RemarkTypeState.initial());

  final LocationService locationService;

  Future<void> init()async{
    emit(RemarkTypeState.loading(state.remarkTypeModel));
    try{
      final remarkType = await locationService.getRemarkType();
      emit(RemarkTypeState.content(remarkType));
    }on ApiError catch(error){
      emit(RemarkTypeState.failed(state.remarkTypeModel,  error.message));
    }
  }
}