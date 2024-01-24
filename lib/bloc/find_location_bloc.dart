import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/find_location_state.dart';

import '../error/api_error.dart';


class FindLocationBloc extends Cubit<FindLocationState>{
  FindLocationBloc(this.homePageService): super(FindLocationState.initial());

  HomePageService homePageService;

  Future<void> init(Map<String, dynamic> data)async{
    try{
      emit(FindLocationState.loading(state.findLocationModel));
      final message = await homePageService.getFindLocation(data);
      emit(FindLocationState.success(state.findLocationModel, message));
    }on ApiError catch(error){
      emit(FindLocationState.failed(state.findLocationModel,  error.message));
    }
  }
}