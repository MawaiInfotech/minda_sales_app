// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_coupon_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ScanCouponModel _$ScanCouponModelFromJson(Map<String, dynamic> json) {
  return _ScanCouponModel.fromJson(json);
}

/// @nodoc
mixin _$ScanCouponModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ScanCouponModelCopyWith<ScanCouponModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScanCouponModelCopyWith<$Res> {
  factory $ScanCouponModelCopyWith(
          ScanCouponModel value, $Res Function(ScanCouponModel) then) =
      _$ScanCouponModelCopyWithImpl<$Res, ScanCouponModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$ScanCouponModelCopyWithImpl<$Res, $Val extends ScanCouponModel>
    implements $ScanCouponModelCopyWith<$Res> {
  _$ScanCouponModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ScanCouponModelImplCopyWith<$Res>
    implements $ScanCouponModelCopyWith<$Res> {
  factory _$$ScanCouponModelImplCopyWith(_$ScanCouponModelImpl value,
          $Res Function(_$ScanCouponModelImpl) then) =
      __$$ScanCouponModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$ScanCouponModelImplCopyWithImpl<$Res>
    extends _$ScanCouponModelCopyWithImpl<$Res, _$ScanCouponModelImpl>
    implements _$$ScanCouponModelImplCopyWith<$Res> {
  __$$ScanCouponModelImplCopyWithImpl(
      _$ScanCouponModelImpl _value, $Res Function(_$ScanCouponModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$ScanCouponModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ScanCouponModelImpl implements _ScanCouponModel {
  const _$ScanCouponModelImpl({this.status = false, this.message = ""});

  factory _$ScanCouponModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScanCouponModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'ScanCouponModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScanCouponModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ScanCouponModelImplCopyWith<_$ScanCouponModelImpl> get copyWith =>
      __$$ScanCouponModelImplCopyWithImpl<_$ScanCouponModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScanCouponModelImplToJson(
      this,
    );
  }
}

abstract class _ScanCouponModel implements ScanCouponModel {
  const factory _ScanCouponModel({final bool status, final String message}) =
      _$ScanCouponModelImpl;

  factory _ScanCouponModel.fromJson(Map<String, dynamic> json) =
      _$ScanCouponModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$ScanCouponModelImplCopyWith<_$ScanCouponModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
