import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/submit_feedback_model.dart';

part 'submit_feedback_state.freezed.dart';

@freezed
class SubmitFeedbackState with _$SubmitFeedbackState {
  const factory SubmitFeedbackState.loading(SubmitFeedbackModel submitFeedbackModel) = _Loading;
  const factory SubmitFeedbackState.content(SubmitFeedbackModel submitFeedbackModel) = _Content;
  const factory SubmitFeedbackState.success(SubmitFeedbackModel submitFeedbackModel, String? message) = _Success;
  const factory SubmitFeedbackState.failed(SubmitFeedbackModel submitFeedbackModel, String message) = _Failed;

  factory SubmitFeedbackState.initial() => const SubmitFeedbackState.content(SubmitFeedbackModel());
}