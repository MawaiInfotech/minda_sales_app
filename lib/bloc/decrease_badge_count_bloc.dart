import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/add_market_state.dart';
import 'package:minda_sales/state/decrease_badge_count_state.dart';

import '../error/api_error.dart';
import '../prefbox.dart';


class DecreaseBadgeCountBloc extends Cubit<DecreaseBadgeCountState>{
  DecreaseBadgeCountBloc(this.homePageService,): super(DecreaseBadgeCountState.initial());

  HomePageService homePageService;

  Future<void> init()async{
    try{
      emit(DecreaseBadgeCountState.loading(state.decreaseBadgeCountModel));
      final message = await homePageService.decreaseBadgeCount(token, frbToken,);
      emit(DecreaseBadgeCountState.success(state.decreaseBadgeCountModel, message));
    }on ApiError catch(error){
      emit(DecreaseBadgeCountState.failed(state.decreaseBadgeCountModel,  error.message));
    }
  }
}