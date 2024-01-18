// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartModelImpl _$$CartModelImplFromJson(Map<String, dynamic> json) =>
    _$CartModelImpl(
      totalAmount: json['totalAmount'] as String? ?? "",
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => CartListModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CartListModel>[],
    );

Map<String, dynamic> _$$CartModelImplToJson(_$CartModelImpl instance) =>
    <String, dynamic>{
      'totalAmount': instance.totalAmount,
      'data': instance.data,
    };
