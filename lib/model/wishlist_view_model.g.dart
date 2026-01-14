// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_view_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WishlistViewModelImpl _$$WishlistViewModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WishlistViewModelImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      part: json['part'] as String? ?? "",
      schemflag: json['schemflag'] as String? ?? "",
      schemeid: json['scheme_id'] as String? ?? "",
      schemremark: json['schemremark'] as String? ?? "",
      partNo: json['part_no'] as String? ?? "",
      description: json['description'] as String? ?? "",
      hsn: json['hsn'] as String? ?? "",
      category: json['category'] as String? ?? "",
      subCategory: json['sub_category'] as String? ?? "",
      segment: json['segment'] as String? ?? "",
      oem: json['oem'] as String? ?? "",
      model: json['model'] as String? ?? "",
      moq: json['moq'] as String? ?? "",
      image: json['image'] as String? ?? "",
      mainPrice: json['main_price'] as String? ?? "",
      type: json['type'] as String? ?? "",
    );

Map<String, dynamic> _$$WishlistViewModelImplToJson(
        _$WishlistViewModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'part': instance.part,
      'schemflag': instance.schemflag,
      'scheme_id': instance.schemeid,
      'schemremark': instance.schemremark,
      'part_no': instance.partNo,
      'description': instance.description,
      'hsn': instance.hsn,
      'category': instance.category,
      'sub_category': instance.subCategory,
      'segment': instance.segment,
      'oem': instance.oem,
      'model': instance.model,
      'moq': instance.moq,
      'image': instance.image,
      'main_price': instance.mainPrice,
      'type': instance.type,
    };
