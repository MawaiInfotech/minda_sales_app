import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/edit_route_model.dart';

part 'edit_route_state.freezed.dart';

@freezed
class EditRouteState with _$EditRouteState {
  const factory EditRouteState.loading(EditRouteModel editRouteModel) = _Loading;
  const factory EditRouteState.content(EditRouteModel editRouteModel) = _Content;
  const factory EditRouteState.success(EditRouteModel editRouteModel, String? message) = _Success;
  const factory EditRouteState.failed( EditRouteModel editRouteModel, String message) = _Failed;

  factory EditRouteState.initial() => const EditRouteState.content(EditRouteModel());
}