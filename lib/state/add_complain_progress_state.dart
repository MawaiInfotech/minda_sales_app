import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/add_complain_progress_model.dart';

part 'add_complain_progress_state.freezed.dart';

@freezed
class AddComplainProgressState with _$AddComplainProgressState {
  const factory AddComplainProgressState.loading(AddComplainProgressModel addComplainProgressModel) = _Loading;
  const factory AddComplainProgressState.content(AddComplainProgressModel addComplainProgressModel) = _Content;
  const factory AddComplainProgressState.success(AddComplainProgressModel addComplainProgressModel, String? message) = _Success;
  const factory AddComplainProgressState.failed( AddComplainProgressModel addComplainProgressModel, String message) = _Failed;

  factory AddComplainProgressState.initial() => const AddComplainProgressState.content(AddComplainProgressModel());
}