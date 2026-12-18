// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'iot_analytics_tabledata_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IotAnalyticsTabledataListModelImpl
    _$$IotAnalyticsTabledataListModelImplFromJson(Map<String, dynamic> json) =>
        _$IotAnalyticsTabledataListModelImpl(
          id: json['id'] as String? ?? "",
          deviceId: json['deviceid'] as String? ?? "",
          keyCount: json['keycount'] as String? ?? "",
          productionQty: json['production_qty'] as String? ?? "",
          runtime: json['runtime'] as String? ?? "",
          bitCut: json['bitcut'] as String? ?? "",
          flatCut: json['flatcut'] as String? ?? "",
          singleSide: json['singleside'] as String? ?? "",
          doubleSide: json['doubleside'] as String? ?? "",
          energy: json['energy'] as String? ?? "",
          rssi: json['rssi'] as String? ?? "",
          status: json['status'] as String? ?? "",
          ver: json['ver'] as String? ?? "",
          productionDate: json['production_date'] as String? ?? "",
          createdAt: json['created_at'] as String? ?? "",
          updatedAt: json['updated_at'] as String? ?? "",
        );

Map<String, dynamic> _$$IotAnalyticsTabledataListModelImplToJson(
        _$IotAnalyticsTabledataListModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deviceid': instance.deviceId,
      'keycount': instance.keyCount,
      'production_qty': instance.productionQty,
      'runtime': instance.runtime,
      'bitcut': instance.bitCut,
      'flatcut': instance.flatCut,
      'singleside': instance.singleSide,
      'doubleside': instance.doubleSide,
      'energy': instance.energy,
      'rssi': instance.rssi,
      'status': instance.status,
      'ver': instance.ver,
      'production_date': instance.productionDate,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
