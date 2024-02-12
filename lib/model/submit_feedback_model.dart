import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_feedback_model.g.dart';
part 'submit_feedback_model.freezed.dart';

@freezed
class SubmitFeedbackModel with _$SubmitFeedbackModel{
  const factory SubmitFeedbackModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _SubmitFeedbackModel;

  factory SubmitFeedbackModel.fromJson(Map<String, dynamic> json) => _$SubmitFeedbackModelFromJson(json);
}