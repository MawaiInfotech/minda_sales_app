import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/feedback_user_type_model.dart';

part 'feedback_user_type_state.freezed.dart';

@freezed
class FeedbackUserTypeState with _$FeedbackUserTypeState {
  const factory FeedbackUserTypeState.loading(List<FeedbackUserTypeModel> feedbackUserTypeModel) =_Loading;
  const factory FeedbackUserTypeState.content(List<FeedbackUserTypeModel> feedbackUserTypeModel) =_Content;
  const factory FeedbackUserTypeState.success(List<FeedbackUserTypeModel> feedbackUserTypeModel) =_Success;
  const factory FeedbackUserTypeState.failed(List<FeedbackUserTypeModel> feedbackUserTypeModel, message) = _Failed;

  factory FeedbackUserTypeState.initial() => const FeedbackUserTypeState.content([]);
}
