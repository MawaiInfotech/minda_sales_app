import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/iot_dealer_list_model.dart';

part 'iot_dealer_list_state.freezed.dart';

@freezed
class IotDealerListState with _$IotDealerListState {
  const factory IotDealerListState.loading(List<IotDealerListModel> iotDealerListModel) =_Loading;
  const factory IotDealerListState.content(List<IotDealerListModel> iotDealerListModel) =_Content;
  const factory IotDealerListState.success(List<IotDealerListModel> iotDealerListModel) =_Success;
  const factory IotDealerListState.failed(List <IotDealerListModel> iotDealerListModel, message) = _Failed;

  factory IotDealerListState.initial() => const IotDealerListState.content([]);
}
