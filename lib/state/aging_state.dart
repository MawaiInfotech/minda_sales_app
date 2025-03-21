import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/aging_model.dart';

part 'aging_state.freezed.dart';

@freezed
class AgingState with _$AgingState {
  const factory AgingState.loading(List<AgingModel> agingModel) = _Loading;
  const factory AgingState.content(List<AgingModel> agingModel) = _Content;
  const factory AgingState.success(List<AgingModel> agingModel) = _Success;
  const factory AgingState.failed( List<AgingModel> agingModel, String message) = _Failed;

  factory AgingState.initial() => const AgingState.content([]);
}