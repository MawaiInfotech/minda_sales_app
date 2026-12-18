// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'iot_analytics_tabledata_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IotAnalyticsTabledataModelImpl _$$IotAnalyticsTabledataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$IotAnalyticsTabledataModelImpl(
      deviceId: json['deviceid'] as String? ?? "",
      fromDate: json['from_date'] as String? ?? "",
      toDate: json['to_date'] as String? ?? "",
      totalRecords: (json['total_records'] as num?)?.toInt() ?? 0,
      pdfUrl: json['pdf_url'] as String? ?? "",
      table_data: (json['table_data'] as List<dynamic>?)
              ?.map((e) => IotAnalyticsTabledataListModel.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          const <IotAnalyticsTabledataListModel>[],
    );

Map<String, dynamic> _$$IotAnalyticsTabledataModelImplToJson(
        _$IotAnalyticsTabledataModelImpl instance) =>
    <String, dynamic>{
      'deviceid': instance.deviceId,
      'from_date': instance.fromDate,
      'to_date': instance.toDate,
      'total_records': instance.totalRecords,
      'pdf_url': instance.pdfUrl,
      'table_data': instance.table_data,
    };
