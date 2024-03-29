import 'package:freezed_annotation/freezed_annotation.dart';

part 'edit_route_model.g.dart';
part 'edit_route_model.freezed.dart';

@freezed
class EditRouteModel with _$EditRouteModel{
  const factory EditRouteModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _EditRouteModel;

  factory EditRouteModel.fromJson(Map<String, dynamic> json) => _$EditRouteModelFromJson(json);
}