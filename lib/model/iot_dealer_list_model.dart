import 'package:freezed_annotation/freezed_annotation.dart';

part 'iot_dealer_list_model.g.dart';
part 'iot_dealer_list_model.freezed.dart';

@freezed
class IotDealerListModel with _$IotDealerListModel{
  const factory IotDealerListModel({
    @JsonKey(name: "dealer_id") @Default("") String dealerId,
    @JsonKey(name: "dealer_name") @Default("") String dealerName,
    @JsonKey(name: "mob_no") @Default("") String mobNo,



  }) = _IotDealerListModel;

  factory IotDealerListModel.fromJson(Map<String, dynamic> json) => _$IotDealerListModelFromJson(json);
}