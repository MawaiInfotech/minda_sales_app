// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'iot_dealer_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IotDealerListModel _$IotDealerListModelFromJson(Map<String, dynamic> json) {
  return _IotDealerListModel.fromJson(json);
}

/// @nodoc
mixin _$IotDealerListModel {
  @JsonKey(name: "dealer_id")
  String get dealerId => throw _privateConstructorUsedError;
  @JsonKey(name: "dealer_name")
  String get dealerName => throw _privateConstructorUsedError;
  @JsonKey(name: "mob_no")
  String get mobNo => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IotDealerListModelCopyWith<IotDealerListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IotDealerListModelCopyWith<$Res> {
  factory $IotDealerListModelCopyWith(
          IotDealerListModel value, $Res Function(IotDealerListModel) then) =
      _$IotDealerListModelCopyWithImpl<$Res, IotDealerListModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "dealer_id") String dealerId,
      @JsonKey(name: "dealer_name") String dealerName,
      @JsonKey(name: "mob_no") String mobNo});
}

/// @nodoc
class _$IotDealerListModelCopyWithImpl<$Res, $Val extends IotDealerListModel>
    implements $IotDealerListModelCopyWith<$Res> {
  _$IotDealerListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dealerId = null,
    Object? dealerName = null,
    Object? mobNo = null,
  }) {
    return _then(_value.copyWith(
      dealerId: null == dealerId
          ? _value.dealerId
          : dealerId // ignore: cast_nullable_to_non_nullable
              as String,
      dealerName: null == dealerName
          ? _value.dealerName
          : dealerName // ignore: cast_nullable_to_non_nullable
              as String,
      mobNo: null == mobNo
          ? _value.mobNo
          : mobNo // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IotDealerListModelImplCopyWith<$Res>
    implements $IotDealerListModelCopyWith<$Res> {
  factory _$$IotDealerListModelImplCopyWith(_$IotDealerListModelImpl value,
          $Res Function(_$IotDealerListModelImpl) then) =
      __$$IotDealerListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "dealer_id") String dealerId,
      @JsonKey(name: "dealer_name") String dealerName,
      @JsonKey(name: "mob_no") String mobNo});
}

/// @nodoc
class __$$IotDealerListModelImplCopyWithImpl<$Res>
    extends _$IotDealerListModelCopyWithImpl<$Res, _$IotDealerListModelImpl>
    implements _$$IotDealerListModelImplCopyWith<$Res> {
  __$$IotDealerListModelImplCopyWithImpl(_$IotDealerListModelImpl _value,
      $Res Function(_$IotDealerListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dealerId = null,
    Object? dealerName = null,
    Object? mobNo = null,
  }) {
    return _then(_$IotDealerListModelImpl(
      dealerId: null == dealerId
          ? _value.dealerId
          : dealerId // ignore: cast_nullable_to_non_nullable
              as String,
      dealerName: null == dealerName
          ? _value.dealerName
          : dealerName // ignore: cast_nullable_to_non_nullable
              as String,
      mobNo: null == mobNo
          ? _value.mobNo
          : mobNo // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IotDealerListModelImpl implements _IotDealerListModel {
  const _$IotDealerListModelImpl(
      {@JsonKey(name: "dealer_id") this.dealerId = "",
      @JsonKey(name: "dealer_name") this.dealerName = "",
      @JsonKey(name: "mob_no") this.mobNo = ""});

  factory _$IotDealerListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$IotDealerListModelImplFromJson(json);

  @override
  @JsonKey(name: "dealer_id")
  final String dealerId;
  @override
  @JsonKey(name: "dealer_name")
  final String dealerName;
  @override
  @JsonKey(name: "mob_no")
  final String mobNo;

  @override
  String toString() {
    return 'IotDealerListModel(dealerId: $dealerId, dealerName: $dealerName, mobNo: $mobNo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IotDealerListModelImpl &&
            (identical(other.dealerId, dealerId) ||
                other.dealerId == dealerId) &&
            (identical(other.dealerName, dealerName) ||
                other.dealerName == dealerName) &&
            (identical(other.mobNo, mobNo) || other.mobNo == mobNo));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, dealerId, dealerName, mobNo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IotDealerListModelImplCopyWith<_$IotDealerListModelImpl> get copyWith =>
      __$$IotDealerListModelImplCopyWithImpl<_$IotDealerListModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IotDealerListModelImplToJson(
      this,
    );
  }
}

abstract class _IotDealerListModel implements IotDealerListModel {
  const factory _IotDealerListModel(
      {@JsonKey(name: "dealer_id") final String dealerId,
      @JsonKey(name: "dealer_name") final String dealerName,
      @JsonKey(name: "mob_no") final String mobNo}) = _$IotDealerListModelImpl;

  factory _IotDealerListModel.fromJson(Map<String, dynamic> json) =
      _$IotDealerListModelImpl.fromJson;

  @override
  @JsonKey(name: "dealer_id")
  String get dealerId;
  @override
  @JsonKey(name: "dealer_name")
  String get dealerName;
  @override
  @JsonKey(name: "mob_no")
  String get mobNo;
  @override
  @JsonKey(ignore: true)
  _$$IotDealerListModelImplCopyWith<_$IotDealerListModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
