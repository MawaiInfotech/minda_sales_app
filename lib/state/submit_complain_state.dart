import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/submit_complain_model.dart';

part 'submit_complain_state.freezed.dart';

@freezed
class SubmitComplainState with _$SubmitComplainState {
  const factory SubmitComplainState.loading(SubmitComplainModel submitComplainModel) = _Loading;
  const factory SubmitComplainState.content(SubmitComplainModel submitComplainModel) = _Content;
  const factory SubmitComplainState.success(SubmitComplainModel submitComplainModel, String? message) = _Success;
  const factory SubmitComplainState.failed(SubmitComplainModel submitComplainModel, String message) = _Failed;

  factory SubmitComplainState.initial() => const SubmitComplainState.content(SubmitComplainModel());
}