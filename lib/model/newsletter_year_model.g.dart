// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'newsletter_year_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NewsletterYearModelImpl _$$NewsletterYearModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NewsletterYearModelImpl(
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
    );

Map<String, dynamic> _$$NewsletterYearModelImplToJson(
        _$NewsletterYearModelImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
