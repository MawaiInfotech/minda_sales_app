import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/checkinout_model.dart';

part 'checkinout_state.freezed.dart';

@freezed
class CheckInOutState with _$CheckInOutState {
  const factory CheckInOutState.loading(CheckInOutModel checkInOutModel) =_Loading;
  const factory CheckInOutState.content(CheckInOutModel checkInOutModel) =_Content;
  const factory CheckInOutState.success(CheckInOutModel checkInOutModel) =_Success;
  const factory CheckInOutState.failed(CheckInOutModel checkInOutModel, message) = _Failed;

  factory CheckInOutState.initial() => const CheckInOutState.content(CheckInOutModel());
}
