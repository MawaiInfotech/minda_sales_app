import 'package:bloc/bloc.dart';
import 'package:minda_sales/state/homepage_state.dart';
import '../error/api_error.dart';
import '../services/homepage_service.dart';


class HomePageBloc extends Cubit<HomepageState>{
  HomePageBloc(this.homePageService): super(HomepageState.initial());

  late HomePageService homePageService;

  Future<void> init()async{
    emit(HomepageState.loading(state.dashboardModel));
    try{
      final homePageDetails = await homePageService.getHomePageData();
      emit(HomepageState.content(homePageDetails!));
    }on ApiError catch(error){
      emit(HomepageState.failed(state.dashboardModel,  error.message));
    }
  }

}