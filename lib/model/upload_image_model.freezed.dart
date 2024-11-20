// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_image_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UploadImageModel _$UploadImageModelFromJson(Map<String, dynamic> json) {
  return _UploadImageModel.fromJson(json);
}

/// @nodoc
mixin _$UploadImageModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UploadImageModelCopyWith<UploadImageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadImageModelCopyWith<$Res> {
  factory $UploadImageModelCopyWith(
          UploadImageModel value, $Res Function(UploadImageModel) then) =
      _$UploadImageModelCopyWithImpl<$Res, UploadImageModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$UploadImageModelCopyWithImpl<$Res, $Val extends UploadImageModel>
    implements $UploadImageModelCopyWith<$Res> {
  _$UploadImageModelCopyWithImpl(this._value, this._then);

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
abstract class _$$UploadImageModelImplCopyWith<$Res>
    implements $UploadImageModelCopyWith<$Res> {
  factory _$$UploadImageModelImplCopyWith(_$UploadImageModelImpl value,
          $Res Function(_$UploadImageModelImpl) then) =
      __$$UploadImageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$UploadImageModelImplCopyWithImpl<$Res>
    extends _$UploadImageModelCopyWithImpl<$Res, _$UploadImageModelImpl>
    implements _$$UploadImageModelImplCopyWith<$Res> {
  __$$UploadImageModelImplCopyWithImpl(_$UploadImageModelImpl _value,
      $Res Function(_$UploadImageModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$UploadImageModelImpl(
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
class _$UploadImageModelImpl implements _UploadImageModel {
  const _$UploadImageModelImpl({this.status = false, this.message = ""});

  factory _$UploadImageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UploadImageModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'UploadImageModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadImageModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadImageModelImplCopyWith<_$UploadImageModelImpl> get copyWith =>
      __$$UploadImageModelImplCopyWithImpl<_$UploadImageModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UploadImageModelImplToJson(
      this,
    );
  }
}

abstract class _UploadImageModel implements UploadImageModel {
  const factory _UploadImageModel({final bool status, final String message}) =
      _$UploadImageModelImpl;

  factory _UploadImageModel.fromJson(Map<String, dynamic> json) =
      _$UploadImageModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$UploadImageModelImplCopyWith<_$UploadImageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
