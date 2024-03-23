// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popup_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PopUpDetailModelImpl _$$PopUpDetailModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PopUpDetailModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      partNo: json['part_no'] as String? ?? "",
      productType: json['prod_type'] as String? ?? "",
      description: json['description'] as String? ?? "",
      mainPrice: json['main_price'] as String? ?? "",
      image: json['image'] as String? ?? "",
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => PopupMediaModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PopupMediaModel>[],
    );

Map<String, dynamic> _$$PopUpDetailModelImplToJson(
        _$PopUpDetailModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'part_no': instance.partNo,
      'prod_type': instance.productType,
      'description': instance.description,
      'main_price': instance.mainPrice,
      'image': instance.image,
      'data': instance.data,
    };
