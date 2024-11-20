// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_complain_progress_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AddComplainProgressModel _$AddComplainProgressModelFromJson(
    Map<String, dynamic> json) {
  return _AddComplainProgressModel.fromJson(json);
}

/// @nodoc
mixin _$AddComplainProgressModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddComplainProgressModelCopyWith<AddComplainProgressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddComplainProgressModelCopyWith<$Res> {
  factory $AddComplainProgressModelCopyWith(AddComplainProgressModel value,
          $Res Function(AddComplainProgressModel) then) =
      _$AddComplainProgressModelCopyWithImpl<$Res, AddComplainProgressModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$AddComplainProgressModelCopyWithImpl<$Res,
        $Val extends AddComplainProgressModel>
    implements $AddComplainProgressModelCopyWith<$Res> {
  _$AddComplainProgressModelCopyWithImpl(this._value, this._then);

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
abstract class _$$AddComplainProgressModelImplCopyWith<$Res>
    implements $AddComplainProgressModelCopyWith<$Res> {
  factory _$$AddComplainProgressModelImplCopyWith(
          _$AddComplainProgressModelImpl value,
          $Res Function(_$AddComplainProgressModelImpl) then) =
      __$$AddComplainProgressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$AddComplainProgressModelImplCopyWithImpl<$Res>
    extends _$AddComplainProgressModelCopyWithImpl<$Res,
        _$AddComplainProgressModelImpl>
    implements _$$AddComplainProgressModelImplCopyWith<$Res> {
  __$$AddComplainProgressModelImplCopyWithImpl(
      _$AddComplainProgressModelImpl _value,
      $Res Function(_$AddComplainProgressModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$AddComplainProgressModelImpl(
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
class _$AddComplainProgressModelImpl implements _AddComplainProgressModel {
  const _$AddComplainProgressModelImpl(
      {this.status = false, this.message = ""});

  factory _$AddComplainProgressModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddComplainProgressModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'AddComplainProgressModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddComplainProgressModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddComplainProgressModelImplCopyWith<_$AddComplainProgressModelImpl>
      get copyWith => __$$AddComplainProgressModelImplCopyWithImpl<
          _$AddComplainProgressModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddComplainProgressModelImplToJson(
      this,
    );
  }
}

abstract class _AddComplainProgressModel implements AddComplainProgressModel {
  const factory _AddComplainProgressModel(
      {final bool status,
      final String message}) = _$AddComplainProgressModelImpl;

  factory _AddComplainProgressModel.fromJson(Map<String, dynamic> json) =
      _$AddComplainProgressModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$AddComplainProgressModelImplCopyWith<_$AddComplainProgressModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
