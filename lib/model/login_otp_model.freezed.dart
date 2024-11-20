// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_otp_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginOTPModel _$LoginOTPModelFromJson(Map<String, dynamic> json) {
  return _LoginOTPModel.fromJson(json);
}

/// @nodoc
mixin _$LoginOTPModel {
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginOTPModelCopyWith<LoginOTPModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginOTPModelCopyWith<$Res> {
  factory $LoginOTPModelCopyWith(
          LoginOTPModel value, $Res Function(LoginOTPModel) then) =
      _$LoginOTPModelCopyWithImpl<$Res, LoginOTPModel>;
  @useResult
  $Res call({String status, String message});
}

/// @nodoc
class _$LoginOTPModelCopyWithImpl<$Res, $Val extends LoginOTPModel>
    implements $LoginOTPModelCopyWith<$Res> {
  _$LoginOTPModelCopyWithImpl(this._value, this._then);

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
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginOTPModelImplCopyWith<$Res>
    implements $LoginOTPModelCopyWith<$Res> {
  factory _$$LoginOTPModelImplCopyWith(
          _$LoginOTPModelImpl value, $Res Function(_$LoginOTPModelImpl) then) =
      __$$LoginOTPModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status, String message});
}

/// @nodoc
class __$$LoginOTPModelImplCopyWithImpl<$Res>
    extends _$LoginOTPModelCopyWithImpl<$Res, _$LoginOTPModelImpl>
    implements _$$LoginOTPModelImplCopyWith<$Res> {
  __$$LoginOTPModelImplCopyWithImpl(
      _$LoginOTPModelImpl _value, $Res Function(_$LoginOTPModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$LoginOTPModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginOTPModelImpl implements _LoginOTPModel {
  const _$LoginOTPModelImpl({this.status = "", this.message = ""});

  factory _$LoginOTPModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginOTPModelImplFromJson(json);

  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'LoginOTPModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginOTPModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginOTPModelImplCopyWith<_$LoginOTPModelImpl> get copyWith =>
      __$$LoginOTPModelImplCopyWithImpl<_$LoginOTPModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginOTPModelImplToJson(
      this,
    );
  }
}

abstract class _LoginOTPModel implements LoginOTPModel {
  const factory _LoginOTPModel({final String status, final String message}) =
      _$LoginOTPModelImpl;

  factory _LoginOTPModel.fromJson(Map<String, dynamic> json) =
      _$LoginOTPModelImpl.fromJson;

  @override
  String get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$LoginOTPModelImplCopyWith<_$LoginOTPModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
