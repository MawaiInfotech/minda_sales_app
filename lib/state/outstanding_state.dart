import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/outstanding_model.dart';

part 'outstanding_state.freezed.dart';

@freezed
class OutstandingState with _$OutstandingState {
  const factory OutstandingState.loading(OutstandingModel outstandingModel) = _Loading;
  const factory OutstandingState.content(OutstandingModel outstandingModel) = _Content;
  const factory OutstandingState.success(OutstandingModel outstandingModel) = _Success;
  const factory OutstandingState.failed( OutstandingModel outstandingModel, String message) = _Failed;

  factory OutstandingState.initial() => const OutstandingState.content(OutstandingModel());
}