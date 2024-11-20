// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'approve_route_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ApproveRouteModel _$ApproveRouteModelFromJson(Map<String, dynamic> json) {
  return _ApproveRouteModel.fromJson(json);
}

/// @nodoc
mixin _$ApproveRouteModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApproveRouteModelCopyWith<ApproveRouteModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApproveRouteModelCopyWith<$Res> {
  factory $ApproveRouteModelCopyWith(
          ApproveRouteModel value, $Res Function(ApproveRouteModel) then) =
      _$ApproveRouteModelCopyWithImpl<$Res, ApproveRouteModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$ApproveRouteModelCopyWithImpl<$Res, $Val extends ApproveRouteModel>
    implements $ApproveRouteModelCopyWith<$Res> {
  _$ApproveRouteModelCopyWithImpl(this._value, this._then);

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
abstract class _$$ApproveRouteModelImplCopyWith<$Res>
    implements $ApproveRouteModelCopyWith<$Res> {
  factory _$$ApproveRouteModelImplCopyWith(_$ApproveRouteModelImpl value,
          $Res Function(_$ApproveRouteModelImpl) then) =
      __$$ApproveRouteModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$ApproveRouteModelImplCopyWithImpl<$Res>
    extends _$ApproveRouteModelCopyWithImpl<$Res, _$ApproveRouteModelImpl>
    implements _$$ApproveRouteModelImplCopyWith<$Res> {
  __$$ApproveRouteModelImplCopyWithImpl(_$ApproveRouteModelImpl _value,
      $Res Function(_$ApproveRouteModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$ApproveRouteModelImpl(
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
class _$ApproveRouteModelImpl implements _ApproveRouteModel {
  const _$ApproveRouteModelImpl({this.status = false, this.message = ""});

  factory _$ApproveRouteModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApproveRouteModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'ApproveRouteModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApproveRouteModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApproveRouteModelImplCopyWith<_$ApproveRouteModelImpl> get copyWith =>
      __$$ApproveRouteModelImplCopyWithImpl<_$ApproveRouteModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApproveRouteModelImplToJson(
      this,
    );
  }
}

abstract class _ApproveRouteModel implements ApproveRouteModel {
  const factory _ApproveRouteModel({final bool status, final String message}) =
      _$ApproveRouteModelImpl;

  factory _ApproveRouteModel.fromJson(Map<String, dynamic> json) =
      _$ApproveRouteModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$ApproveRouteModelImplCopyWith<_$ApproveRouteModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
