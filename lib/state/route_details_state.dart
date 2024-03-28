import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/route_details_model.dart';


part 'route_details_state.freezed.dart';

@freezed
class RouteDetailsState with _$RouteDetailsState {
  const factory RouteDetailsState.loading(List<RouteDetailsModel> routeDetailsModel) =_Loading;
  const factory RouteDetailsState.content(List<RouteDetailsModel> routeDetailsModel) =_Content;
  const factory RouteDetailsState.success(List<RouteDetailsModel> routeDetailsModel) =_Success;
  const factory RouteDetailsState.failed(List <RouteDetailsModel> routeDetailsModel, message) = _Failed;

  factory RouteDetailsState.initial() => const RouteDetailsState.content([]);
}
