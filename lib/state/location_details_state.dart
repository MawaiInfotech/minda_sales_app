import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/pages/location_details_model.dart';

part 'location_details_state.freezed.dart';

@freezed
class LocationDetailsState with _$LocationDetailsState {
  const factory LocationDetailsState.loading(List<LocationDetailsModel> locationDetailsModel) =_Loading;
  const factory LocationDetailsState.content(List<LocationDetailsModel> locationDetailsModel) =_Content;
  const factory LocationDetailsState.success(List<LocationDetailsModel> locationDetailsModel) =_Success;
  const factory LocationDetailsState.failed(List<LocationDetailsModel> locationDetailsModel, message) = _Failed;

  factory LocationDetailsState.initial() => const LocationDetailsState.content([]);
}