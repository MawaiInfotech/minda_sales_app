// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_route_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EditRouteModel _$EditRouteModelFromJson(Map<String, dynamic> json) {
  return _EditRouteModel.fromJson(json);
}

/// @nodoc
mixin _$EditRouteModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EditRouteModelCopyWith<EditRouteModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditRouteModelCopyWith<$Res> {
  factory $EditRouteModelCopyWith(
          EditRouteModel value, $Res Function(EditRouteModel) then) =
      _$EditRouteModelCopyWithImpl<$Res, EditRouteModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$EditRouteModelCopyWithImpl<$Res, $Val extends EditRouteModel>
    implements $EditRouteModelCopyWith<$Res> {
  _$EditRouteModelCopyWithImpl(this._value, this._then);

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
abstract class _$$EditRouteModelImplCopyWith<$Res>
    implements $EditRouteModelCopyWith<$Res> {
  factory _$$EditRouteModelImplCopyWith(_$EditRouteModelImpl value,
          $Res Function(_$EditRouteModelImpl) then) =
      __$$EditRouteModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$EditRouteModelImplCopyWithImpl<$Res>
    extends _$EditRouteModelCopyWithImpl<$Res, _$EditRouteModelImpl>
    implements _$$EditRouteModelImplCopyWith<$Res> {
  __$$EditRouteModelImplCopyWithImpl(
      _$EditRouteModelImpl _value, $Res Function(_$EditRouteModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$EditRouteModelImpl(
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
class _$EditRouteModelImpl implements _EditRouteModel {
  const _$EditRouteModelImpl({this.status = false, this.message = ""});

  factory _$EditRouteModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EditRouteModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'EditRouteModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditRouteModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EditRouteModelImplCopyWith<_$EditRouteModelImpl> get copyWith =>
      __$$EditRouteModelImplCopyWithImpl<_$EditRouteModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EditRouteModelImplToJson(
      this,
    );
  }
}

abstract class _EditRouteModel implements EditRouteModel {
  const factory _EditRouteModel({final bool status, final String message}) =
      _$EditRouteModelImpl;

  factory _EditRouteModel.fromJson(Map<String, dynamic> json) =
      _$EditRouteModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$EditRouteModelImplCopyWith<_$EditRouteModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
