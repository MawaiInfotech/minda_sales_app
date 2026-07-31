import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/device_details_model.dart';

part 'device_details_state.freezed.dart';

@freezed
class DeviceDetailsState with _$DeviceDetailsState {
  const factory DeviceDetailsState.loading(DeviceDetailsModel deviceDetailsModel) =_Loading;
  const factory DeviceDetailsState.content(DeviceDetailsModel deviceDetailsModel) =_Content;
  const factory DeviceDetailsState.success(DeviceDetailsModel deviceDetailsModel) =_Success;
  const factory DeviceDetailsState.failed( DeviceDetailsModel deviceDetailsModel, message) = _Failed;

  factory DeviceDetailsState.initial() => const DeviceDetailsState.content(DeviceDetailsModel());
}
