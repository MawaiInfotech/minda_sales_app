import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/event_state.dart';
import 'package:minda_sales/state/newsletter_year_state.dart';
import 'package:minda_sales/state/popup_media_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';

class NewsletterYearBloc extends Cubit<NewsletterYearState>{
  NewsletterYearBloc(this.homePageService,) : super(NewsletterYearState.initial());

  HomePageService homePageService;

  Future<void> init()async{
    emit(NewsletterYearState.loading(state.newsletterYearModel));
    try{
      //  final token = loginService.getCurrentUser?.token;
      final list = await homePageService.getNewsletterYearList();
      emit(NewsletterYearState.content(list!));
    }on ApiError catch(error){
      emit(NewsletterYearState.failed(state.newsletterYearModel,  error.message));
    }
  }
}