// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'addwishlist_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AddWislistModel _$AddWislistModelFromJson(Map<String, dynamic> json) {
  return _AddWislistModel.fromJson(json);
}

/// @nodoc
mixin _$AddWislistModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddWislistModelCopyWith<AddWislistModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddWislistModelCopyWith<$Res> {
  factory $AddWislistModelCopyWith(
          AddWislistModel value, $Res Function(AddWislistModel) then) =
      _$AddWislistModelCopyWithImpl<$Res, AddWislistModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$AddWislistModelCopyWithImpl<$Res, $Val extends AddWislistModel>
    implements $AddWislistModelCopyWith<$Res> {
  _$AddWislistModelCopyWithImpl(this._value, this._then);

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
abstract class _$$AddWislistModelImplCopyWith<$Res>
    implements $AddWislistModelCopyWith<$Res> {
  factory _$$AddWislistModelImplCopyWith(_$AddWislistModelImpl value,
          $Res Function(_$AddWislistModelImpl) then) =
      __$$AddWislistModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$AddWislistModelImplCopyWithImpl<$Res>
    extends _$AddWislistModelCopyWithImpl<$Res, _$AddWislistModelImpl>
    implements _$$AddWislistModelImplCopyWith<$Res> {
  __$$AddWislistModelImplCopyWithImpl(
      _$AddWislistModelImpl _value, $Res Function(_$AddWislistModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$AddWislistModelImpl(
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
class _$AddWislistModelImpl implements _AddWislistModel {
  const _$AddWislistModelImpl({this.status = false, this.message = ""});

  factory _$AddWislistModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddWislistModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'AddWislistModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddWislistModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddWislistModelImplCopyWith<_$AddWislistModelImpl> get copyWith =>
      __$$AddWislistModelImplCopyWithImpl<_$AddWislistModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddWislistModelImplToJson(
      this,
    );
  }
}

abstract class _AddWislistModel implements AddWislistModel {
  const factory _AddWislistModel({final bool status, final String message}) =
      _$AddWislistModelImpl;

  factory _AddWislistModel.fromJson(Map<String, dynamic> json) =
      _$AddWislistModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$AddWislistModelImplCopyWith<_$AddWislistModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
