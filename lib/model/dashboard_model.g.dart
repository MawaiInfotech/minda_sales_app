// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardModelImpl _$$DashboardModelImplFromJson(Map<String, dynamic> json) =>
    _$DashboardModelImpl(
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => HomeDataModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HomeDataModel>[],
      banner_data: (json['banner_data'] as List<dynamic>?)
              ?.map((e) => BannerModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <BannerModel>[],
    );

Map<String, dynamic> _$$DashboardModelImplToJson(
        _$DashboardModelImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'banner_data': instance.banner_data,
    };
