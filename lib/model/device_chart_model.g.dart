// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_chart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeviceChartModelImpl _$$DeviceChartModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DeviceChartModelImpl(
      status: json['status'] as bool? ?? false,
      filter: json['filter'] as String? ?? "",
      deviceId: json['deviceid'] as String? ?? "",
      totalRecords: (json['total_records'] as num?)?.toInt() ?? 0,
      chart: json['chart'] == null
          ? const DeviceChart()
          : DeviceChart.fromJson(json['chart'] as Map<String, dynamic>),
      tableData: (json['table_data'] as List<dynamic>?)
              ?.map((e) => DeviceTableData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$DeviceChartModelImplToJson(
        _$DeviceChartModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'filter': instance.filter,
      'deviceid': instance.deviceId,
      'total_records': instance.totalRecords,
      'chart': instance.chart,
      'table_data': instance.tableData,
    };

_$DeviceChartImpl _$$DeviceChartImplFromJson(Map<String, dynamic> json) =>
    _$DeviceChartImpl(
      labels: (json['labels'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      keyCount: (json['keycount'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      flatCut: (json['flatcut'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      bitCut: (json['bitcut'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      singleSide: (json['singleside'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      doubleSide: (json['doubleside'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      energy: (json['energy'] as List<dynamic>?)
              ?.map((e) => (e as num).toDouble())
              .toList() ??
          const [],
      runtime: (json['runtime'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$DeviceChartImplToJson(_$DeviceChartImpl instance) =>
    <String, dynamic>{
      'labels': instance.labels,
      'keycount': instance.keyCount,
      'flatcut': instance.flatCut,
      'bitcut': instance.bitCut,
      'singleside': instance.singleSide,
      'doubleside': instance.doubleSide,
      'energy': instance.energy,
      'runtime': instance.runtime,
    };

_$DeviceTableDataImpl _$$DeviceTableDataImplFromJson(
        Map<String, dynamic> json) =>
    _$DeviceTableDataImpl(
      id: json['id'] as String? ?? "",
      deviceId: json['deviceid'] as String? ?? "",
      keycount: json['keycount'] as String? ?? "",
      productionQty: json['production_qty'] as String? ?? "",
      runtime: json['runtime'] as String? ?? "",
      bitcut: json['bitcut'] as String? ?? "",
      flatcut: json['flatcut'] as String? ?? "",
      singleside: json['singleside'] as String? ?? "",
      doubleside: json['doubleside'] as String? ?? "",
      energy: json['energy'] as String? ?? "",
      rssi: json['rssi'] as String? ?? "",
      status: json['status'] as String? ?? "",
      ver: json['ver'] as String? ?? "",
      productionDate: json['production_date'] as String? ?? "",
      createdAt: json['created_at'] as String? ?? "",
      updatedAt: json['updated_at'] as String? ?? "",
    );

Map<String, dynamic> _$$DeviceTableDataImplToJson(
        _$DeviceTableDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deviceid': instance.deviceId,
      'keycount': instance.keycount,
      'production_qty': instance.productionQty,
      'runtime': instance.runtime,
      'bitcut': instance.bitcut,
      'flatcut': instance.flatcut,
      'singleside': instance.singleside,
      'doubleside': instance.doubleside,
      'energy': instance.energy,
      'rssi': instance.rssi,
      'status': instance.status,
      'ver': instance.ver,
      'production_date': instance.productionDate,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
