// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_complain_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubmitComplainModel _$SubmitComplainModelFromJson(Map<String, dynamic> json) {
  return _SubmitComplainModel.fromJson(json);
}

/// @nodoc
mixin _$SubmitComplainModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SubmitComplainModelCopyWith<SubmitComplainModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmitComplainModelCopyWith<$Res> {
  factory $SubmitComplainModelCopyWith(
          SubmitComplainModel value, $Res Function(SubmitComplainModel) then) =
      _$SubmitComplainModelCopyWithImpl<$Res, SubmitComplainModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$SubmitComplainModelCopyWithImpl<$Res, $Val extends SubmitComplainModel>
    implements $SubmitComplainModelCopyWith<$Res> {
  _$SubmitComplainModelCopyWithImpl(this._value, this._then);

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
abstract class _$$SubmitComplainModelImplCopyWith<$Res>
    implements $SubmitComplainModelCopyWith<$Res> {
  factory _$$SubmitComplainModelImplCopyWith(_$SubmitComplainModelImpl value,
          $Res Function(_$SubmitComplainModelImpl) then) =
      __$$SubmitComplainModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$SubmitComplainModelImplCopyWithImpl<$Res>
    extends _$SubmitComplainModelCopyWithImpl<$Res, _$SubmitComplainModelImpl>
    implements _$$SubmitComplainModelImplCopyWith<$Res> {
  __$$SubmitComplainModelImplCopyWithImpl(_$SubmitComplainModelImpl _value,
      $Res Function(_$SubmitComplainModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$SubmitComplainModelImpl(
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
class _$SubmitComplainModelImpl implements _SubmitComplainModel {
  const _$SubmitComplainModelImpl({this.status = false, this.message = ""});

  factory _$SubmitComplainModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmitComplainModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'SubmitComplainModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmitComplainModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmitComplainModelImplCopyWith<_$SubmitComplainModelImpl> get copyWith =>
      __$$SubmitComplainModelImplCopyWithImpl<_$SubmitComplainModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmitComplainModelImplToJson(
      this,
    );
  }
}

abstract class _SubmitComplainModel implements SubmitComplainModel {
  const factory _SubmitComplainModel(
      {final bool status, final String message}) = _$SubmitComplainModelImpl;

  factory _SubmitComplainModel.fromJson(Map<String, dynamic> json) =
      _$SubmitComplainModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$SubmitComplainModelImplCopyWith<_$SubmitComplainModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
