import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_model.dart';
import 'package:minda_sales/model/device_info_model.dart';

part 'device_info_state.freezed.dart';

@freezed
class DeviceInfoState with _$DeviceInfoState {
  const factory DeviceInfoState.loading(DeviceInfoModel deviceInfoModel) =_Loading;
  const factory DeviceInfoState.content(DeviceInfoModel deviceInfoModel) =_Content;
  const factory DeviceInfoState.success(DeviceInfoModel deviceInfoModel) =_Success;
  const factory DeviceInfoState.failed( DeviceInfoModel deviceInfoModel, message) = _Failed;

  factory DeviceInfoState.initial() => const DeviceInfoState.content(DeviceInfoModel());
}
