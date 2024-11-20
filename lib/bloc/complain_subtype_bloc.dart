import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/state/complain_subtype_state.dart';
import '../error/api_error.dart';

class ComplainSubtypeBloc extends Cubit<ComplainSubtypeState> {
  ComplainSubtypeBloc(this.feedbackService)
      : super(ComplainSubtypeState.initial());

  final FeedbackService feedbackService;

  Future<void> init(String type) async {
    emit(ComplainSubtypeState.loading(state.complainSubtypeModel));
    try {
      final subType = await feedbackService.getComplainSubtypeListData(type);
      emit(ComplainSubtypeState.content(subType));
    } on ApiError catch (error) {
      emit(ComplainSubtypeState.failed(
          state.complainSubtypeModel, error.message));
    }
  }
}