// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expo_register_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ExpoRegisterModel _$ExpoRegisterModelFromJson(Map<String, dynamic> json) {
  return _ExpoRegisterModel.fromJson(json);
}

/// @nodoc
mixin _$ExpoRegisterModel {
  @JsonKey(name: "status")
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: "message")
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExpoRegisterModelCopyWith<ExpoRegisterModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExpoRegisterModelCopyWith<$Res> {
  factory $ExpoRegisterModelCopyWith(
          ExpoRegisterModel value, $Res Function(ExpoRegisterModel) then) =
      _$ExpoRegisterModelCopyWithImpl<$Res, ExpoRegisterModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "status") String status,
      @JsonKey(name: "message") String message});
}

/// @nodoc
class _$ExpoRegisterModelCopyWithImpl<$Res, $Val extends ExpoRegisterModel>
    implements $ExpoRegisterModelCopyWith<$Res> {
  _$ExpoRegisterModelCopyWithImpl(this._value, this._then);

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
abstract class _$$ExpoRegisterModelImplCopyWith<$Res>
    implements $ExpoRegisterModelCopyWith<$Res> {
  factory _$$ExpoRegisterModelImplCopyWith(_$ExpoRegisterModelImpl value,
          $Res Function(_$ExpoRegisterModelImpl) then) =
      __$$ExpoRegisterModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "status") String status,
      @JsonKey(name: "message") String message});
}

/// @nodoc
class __$$ExpoRegisterModelImplCopyWithImpl<$Res>
    extends _$ExpoRegisterModelCopyWithImpl<$Res, _$ExpoRegisterModelImpl>
    implements _$$ExpoRegisterModelImplCopyWith<$Res> {
  __$$ExpoRegisterModelImplCopyWithImpl(_$ExpoRegisterModelImpl _value,
      $Res Function(_$ExpoRegisterModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$ExpoRegisterModelImpl(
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
class _$ExpoRegisterModelImpl implements _ExpoRegisterModel {
  const _$ExpoRegisterModelImpl(
      {@JsonKey(name: "status") this.status = "",
      @JsonKey(name: "message") this.message = ""});

  factory _$ExpoRegisterModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExpoRegisterModelImplFromJson(json);

  @override
  @JsonKey(name: "status")
  final String status;
  @override
  @JsonKey(name: "message")
  final String message;

  @override
  String toString() {
    return 'ExpoRegisterModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExpoRegisterModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExpoRegisterModelImplCopyWith<_$ExpoRegisterModelImpl> get copyWith =>
      __$$ExpoRegisterModelImplCopyWithImpl<_$ExpoRegisterModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExpoRegisterModelImplToJson(
      this,
    );
  }
}

abstract class _ExpoRegisterModel implements ExpoRegisterModel {
  const factory _ExpoRegisterModel(
          {@JsonKey(name: "status") final String status,
          @JsonKey(name: "message") final String message}) =
      _$ExpoRegisterModelImpl;

  factory _ExpoRegisterModel.fromJson(Map<String, dynamic> json) =
      _$ExpoRegisterModelImpl.fromJson;

  @override
  @JsonKey(name: "status")
  String get status;
  @override
  @JsonKey(name: "message")
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$ExpoRegisterModelImplCopyWith<_$ExpoRegisterModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
