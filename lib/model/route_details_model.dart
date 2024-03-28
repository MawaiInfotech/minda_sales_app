import 'package:freezed_annotation/freezed_annotation.dart';

part 'route_details_model.g.dart';
part 'route_details_model.freezed.dart';

@freezed
class RouteDetailsModel with _$RouteDetailsModel{
  const factory RouteDetailsModel({
    @JsonKey(name: "id") @Default(0) int id,
    @JsonKey(name: "emp_id") @Default("") String empId,
    @JsonKey(name: "fr_date") @Default("") String fromDate,
    @JsonKey(name: "route") @Default("") String route,
    @JsonKey(name: "to_date") @Default("") String toDate,
    @JsonKey(name: "editstatus") @Default("") String editStatus,
  }) = _RouteDetailsModel;

  factory RouteDetailsModel.fromJson(Map<String, dynamic> json) => _$RouteDetailsModelFromJson(json);
}