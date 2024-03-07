import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/network_details_model.dart';

part 'network_details_state.freezed.dart';

@freezed
class NetworkDetailsState with _$NetworkDetailsState {
  const factory NetworkDetailsState.loading(List<NetworkDetailsModel> networkDetailsModel) =_Loading;
  const factory NetworkDetailsState.content(List<NetworkDetailsModel> networkDetailsModel) =_Content;
  const factory NetworkDetailsState.success(List<NetworkDetailsModel> networkDetailsModel) =_Success;
  const factory NetworkDetailsState.failed(List <NetworkDetailsModel> networkDetailsModel, message) = _Failed;

  factory NetworkDetailsState.initial() => const NetworkDetailsState.content([]);
}
