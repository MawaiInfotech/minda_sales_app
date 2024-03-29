import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/state/complain_terms_state.dart';

import '../error/api_error.dart';


class ComplainTermsBloc extends Cubit<ComplainTermsState>{
  ComplainTermsBloc(this.feedbackService,): super(ComplainTermsState.initial());

  FeedbackService feedbackService;

  Future<void> init()async{
    try{
      emit(ComplainTermsState.loading(state.complainTermsModel));
      final message = await feedbackService.getComplainTerms();
      emit(ComplainTermsState.content(message!));
    }on ApiError catch(error){
      emit(ComplainTermsState.failed(state.complainTermsModel,  error.message));
    }
  }
}