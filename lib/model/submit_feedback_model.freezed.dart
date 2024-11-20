// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_feedback_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubmitFeedbackModel _$SubmitFeedbackModelFromJson(Map<String, dynamic> json) {
  return _SubmitFeedbackModel.fromJson(json);
}

/// @nodoc
mixin _$SubmitFeedbackModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SubmitFeedbackModelCopyWith<SubmitFeedbackModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmitFeedbackModelCopyWith<$Res> {
  factory $SubmitFeedbackModelCopyWith(
          SubmitFeedbackModel value, $Res Function(SubmitFeedbackModel) then) =
      _$SubmitFeedbackModelCopyWithImpl<$Res, SubmitFeedbackModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$SubmitFeedbackModelCopyWithImpl<$Res, $Val extends SubmitFeedbackModel>
    implements $SubmitFeedbackModelCopyWith<$Res> {
  _$SubmitFeedbackModelCopyWithImpl(this._value, this._then);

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
abstract class _$$SubmitFeedbackModelImplCopyWith<$Res>
    implements $SubmitFeedbackModelCopyWith<$Res> {
  factory _$$SubmitFeedbackModelImplCopyWith(_$SubmitFeedbackModelImpl value,
          $Res Function(_$SubmitFeedbackModelImpl) then) =
      __$$SubmitFeedbackModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$SubmitFeedbackModelImplCopyWithImpl<$Res>
    extends _$SubmitFeedbackModelCopyWithImpl<$Res, _$SubmitFeedbackModelImpl>
    implements _$$SubmitFeedbackModelImplCopyWith<$Res> {
  __$$SubmitFeedbackModelImplCopyWithImpl(_$SubmitFeedbackModelImpl _value,
      $Res Function(_$SubmitFeedbackModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$SubmitFeedbackModelImpl(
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
class _$SubmitFeedbackModelImpl implements _SubmitFeedbackModel {
  const _$SubmitFeedbackModelImpl({this.status = false, this.message = ""});

  factory _$SubmitFeedbackModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmitFeedbackModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'SubmitFeedbackModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmitFeedbackModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmitFeedbackModelImplCopyWith<_$SubmitFeedbackModelImpl> get copyWith =>
      __$$SubmitFeedbackModelImplCopyWithImpl<_$SubmitFeedbackModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmitFeedbackModelImplToJson(
      this,
    );
  }
}

abstract class _SubmitFeedbackModel implements SubmitFeedbackModel {
  const factory _SubmitFeedbackModel(
      {final bool status, final String message}) = _$SubmitFeedbackModelImpl;

  factory _SubmitFeedbackModel.fromJson(Map<String, dynamic> json) =
      _$SubmitFeedbackModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$SubmitFeedbackModelImplCopyWith<_$SubmitFeedbackModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
