// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'iot_dealer_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IotDealerListModelImpl _$$IotDealerListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$IotDealerListModelImpl(
      dealerId: json['dealer_id'] as String? ?? "",
      dealerName: json['dealer_name'] as String? ?? "",
      mobNo: json['mob_no'] as String? ?? "",
    );

Map<String, dynamic> _$$IotDealerListModelImplToJson(
        _$IotDealerListModelImpl instance) =>
    <String, dynamic>{
      'dealer_id': instance.dealerId,
      'dealer_name': instance.dealerName,
      'mob_no': instance.mobNo,
    };
