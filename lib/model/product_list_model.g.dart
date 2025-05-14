// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductListModelImpl _$$ProductListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductListModelImpl(
      partNo: json['part_no'] as String? ?? "",
      description: json['description'] as String? ?? "",
      hsn: json['hsn'] as String? ?? "",
      category: json['category'] as String? ?? "",
      subCategory: json['sub_category'] as String? ?? "",
      segment: json['segment'] as String? ?? "",
      subSegment: json['sub_segment'] as String? ?? "",
      oem: json['oem'] as String? ?? "",
      model: json['model'] as String? ?? "",
      moq: json['moq'] as String? ?? "",
      image: json['image'] as String? ?? "",
      imagePath: json['image_path'] as String? ?? "",
      schemflag: json['schemflag'] as String? ?? "",
      schemeid: json['scheme_id'] as String? ?? "",
      schemremark: json['schemremark'] as String? ?? "",
      mainPrice: json['main_price'] as String? ?? "",
      specialOffer: json['special_offer'] as String? ?? "",
      wishlistStatus: json['wishliststatus'] as bool? ?? false,
    );

Map<String, dynamic> _$$ProductListModelImplToJson(
        _$ProductListModelImpl instance) =>
    <String, dynamic>{
      'part_no': instance.partNo,
      'description': instance.description,
      'hsn': instance.hsn,
      'category': instance.category,
      'sub_category': instance.subCategory,
      'segment': instance.segment,
      'sub_segment': instance.subSegment,
      'oem': instance.oem,
      'model': instance.model,
      'moq': instance.moq,
      'image': instance.image,
      'image_path': instance.imagePath,
      'schemflag': instance.schemflag,
      'scheme_id': instance.schemeid,
      'schemremark': instance.schemremark,
      'main_price': instance.mainPrice,
      'special_offer': instance.specialOffer,
      'wishliststatus': instance.wishlistStatus,
    };
