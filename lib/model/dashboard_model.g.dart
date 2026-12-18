// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardModelImpl _$$DashboardModelImplFromJson(Map<String, dynamic> json) =>
    _$DashboardModelImpl(
      userStatus: json['userstatus'] as String? ?? "",
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => HomeDataModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HomeDataModel>[],
      banner_data: (json['banner_data'] as List<dynamic>?)
              ?.map((e) => BannerModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <BannerModel>[],
      videobanner: (json['videobanner'] as List<dynamic>?)
              ?.map((e) => VideoBannerModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <VideoBannerModel>[],
    );

Map<String, dynamic> _$$DashboardModelImplToJson(
        _$DashboardModelImpl instance) =>
    <String, dynamic>{
      'userstatus': instance.userStatus,
      'data': instance.data,
      'banner_data': instance.banner_data,
      'videobanner': instance.videobanner,
    };
