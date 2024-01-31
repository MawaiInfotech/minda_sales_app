// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'removewishlist_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RemoveWishlistModelImpl _$$RemoveWishlistModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RemoveWishlistModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$RemoveWishlistModelImplToJson(
        _$RemoveWishlistModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
