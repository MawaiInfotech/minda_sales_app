import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/approve_route_model.dart';

part 'approve_route_state.freezed.dart';

@freezed
class ApproveRouteState with _$ApproveRouteState {
  const factory ApproveRouteState.loading(ApproveRouteModel approveRouteModel) = _Loading;
  const factory ApproveRouteState.content(ApproveRouteModel approveRouteModel) = _Content;
  const factory ApproveRouteState.success(ApproveRouteModel approveRouteModel, String? message) = _Success;
  const factory ApproveRouteState.failed( ApproveRouteModel approveRouteModel, String message) = _Failed;

  factory ApproveRouteState.initial() => const ApproveRouteState.content(ApproveRouteModel());
}