// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forget_password_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ForgetPasswordModel _$ForgetPasswordModelFromJson(Map<String, dynamic> json) {
  return _ForgetPasswordModel.fromJson(json);
}

/// @nodoc
mixin _$ForgetPasswordModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get cust_code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ForgetPasswordModelCopyWith<ForgetPasswordModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ForgetPasswordModelCopyWith<$Res> {
  factory $ForgetPasswordModelCopyWith(
          ForgetPasswordModel value, $Res Function(ForgetPasswordModel) then) =
      _$ForgetPasswordModelCopyWithImpl<$Res, ForgetPasswordModel>;
  @useResult
  $Res call({bool status, String message, String cust_code});
}

/// @nodoc
class _$ForgetPasswordModelCopyWithImpl<$Res, $Val extends ForgetPasswordModel>
    implements $ForgetPasswordModelCopyWith<$Res> {
  _$ForgetPasswordModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? cust_code = null,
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
      cust_code: null == cust_code
          ? _value.cust_code
          : cust_code // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ForgetPasswordModelImplCopyWith<$Res>
    implements $ForgetPasswordModelCopyWith<$Res> {
  factory _$$ForgetPasswordModelImplCopyWith(_$ForgetPasswordModelImpl value,
          $Res Function(_$ForgetPasswordModelImpl) then) =
      __$$ForgetPasswordModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, String cust_code});
}

/// @nodoc
class __$$ForgetPasswordModelImplCopyWithImpl<$Res>
    extends _$ForgetPasswordModelCopyWithImpl<$Res, _$ForgetPasswordModelImpl>
    implements _$$ForgetPasswordModelImplCopyWith<$Res> {
  __$$ForgetPasswordModelImplCopyWithImpl(_$ForgetPasswordModelImpl _value,
      $Res Function(_$ForgetPasswordModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? cust_code = null,
  }) {
    return _then(_$ForgetPasswordModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      cust_code: null == cust_code
          ? _value.cust_code
          : cust_code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ForgetPasswordModelImpl implements _ForgetPasswordModel {
  const _$ForgetPasswordModelImpl(
      {this.status = false, this.message = "", this.cust_code = ""});

  factory _$ForgetPasswordModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ForgetPasswordModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String cust_code;

  @override
  String toString() {
    return 'ForgetPasswordModel(status: $status, message: $message, cust_code: $cust_code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ForgetPasswordModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.cust_code, cust_code) ||
                other.cust_code == cust_code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, cust_code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ForgetPasswordModelImplCopyWith<_$ForgetPasswordModelImpl> get copyWith =>
      __$$ForgetPasswordModelImplCopyWithImpl<_$ForgetPasswordModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ForgetPasswordModelImplToJson(
      this,
    );
  }
}

abstract class _ForgetPasswordModel implements ForgetPasswordModel {
  const factory _ForgetPasswordModel(
      {final bool status,
      final String message,
      final String cust_code}) = _$ForgetPasswordModelImpl;

  factory _ForgetPasswordModel.fromJson(Map<String, dynamic> json) =
      _$ForgetPasswordModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  String get cust_code;
  @override
  @JsonKey(ignore: true)
  _$$ForgetPasswordModelImplCopyWith<_$ForgetPasswordModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
