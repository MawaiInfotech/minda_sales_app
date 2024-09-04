import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/state/feedback_user_type_state.dart';
import '../error/api_error.dart';

class FeedbackUserTypeBloc extends Cubit<FeedbackUserTypeState> {
  FeedbackUserTypeBloc(this.feedbackService)
      : super(FeedbackUserTypeState.initial());

  final FeedbackService feedbackService;

  Future<void> init() async {
    emit(FeedbackUserTypeState.loading(state.feedbackUserTypeModel));
    try {
      final userType = await feedbackService.getUserType();
      emit(FeedbackUserTypeState.content(userType));
    } on ApiError catch (error) {
      emit(FeedbackUserTypeState.failed(
          state.feedbackUserTypeModel, error.message));
    }
  }
}