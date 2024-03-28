import 'package:freezed_annotation/freezed_annotation.dart';

part 'approve_route_model.g.dart';
part 'approve_route_model.freezed.dart';

@freezed
class ApproveRouteModel with _$ApproveRouteModel{
  const factory ApproveRouteModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _ApproveRouteModel;

  factory ApproveRouteModel.fromJson(Map<String, dynamic> json) => _$ApproveRouteModelFromJson(json);
}