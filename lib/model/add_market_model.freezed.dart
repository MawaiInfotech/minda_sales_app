// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_market_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AddMarketModel _$AddMarketModelFromJson(Map<String, dynamic> json) {
  return _AddMarketModel.fromJson(json);
}

/// @nodoc
mixin _$AddMarketModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddMarketModelCopyWith<AddMarketModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddMarketModelCopyWith<$Res> {
  factory $AddMarketModelCopyWith(
          AddMarketModel value, $Res Function(AddMarketModel) then) =
      _$AddMarketModelCopyWithImpl<$Res, AddMarketModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$AddMarketModelCopyWithImpl<$Res, $Val extends AddMarketModel>
    implements $AddMarketModelCopyWith<$Res> {
  _$AddMarketModelCopyWithImpl(this._value, this._then);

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
abstract class _$$AddMarketModelImplCopyWith<$Res>
    implements $AddMarketModelCopyWith<$Res> {
  factory _$$AddMarketModelImplCopyWith(_$AddMarketModelImpl value,
          $Res Function(_$AddMarketModelImpl) then) =
      __$$AddMarketModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$AddMarketModelImplCopyWithImpl<$Res>
    extends _$AddMarketModelCopyWithImpl<$Res, _$AddMarketModelImpl>
    implements _$$AddMarketModelImplCopyWith<$Res> {
  __$$AddMarketModelImplCopyWithImpl(
      _$AddMarketModelImpl _value, $Res Function(_$AddMarketModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$AddMarketModelImpl(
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
class _$AddMarketModelImpl implements _AddMarketModel {
  const _$AddMarketModelImpl({this.status = false, this.message = ""});

  factory _$AddMarketModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddMarketModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'AddMarketModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddMarketModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddMarketModelImplCopyWith<_$AddMarketModelImpl> get copyWith =>
      __$$AddMarketModelImplCopyWithImpl<_$AddMarketModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddMarketModelImplToJson(
      this,
    );
  }
}

abstract class _AddMarketModel implements AddMarketModel {
  const factory _AddMarketModel({final bool status, final String message}) =
      _$AddMarketModelImpl;

  factory _AddMarketModel.fromJson(Map<String, dynamic> json) =
      _$AddMarketModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$AddMarketModelImplCopyWith<_$AddMarketModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
