// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complain_terms_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ComplainTermsModel _$ComplainTermsModelFromJson(Map<String, dynamic> json) {
  return _ComplainTermsModel.fromJson(json);
}

/// @nodoc
mixin _$ComplainTermsModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ComplainTermsModelCopyWith<ComplainTermsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplainTermsModelCopyWith<$Res> {
  factory $ComplainTermsModelCopyWith(
          ComplainTermsModel value, $Res Function(ComplainTermsModel) then) =
      _$ComplainTermsModelCopyWithImpl<$Res, ComplainTermsModel>;
  @useResult
  $Res call({bool status, String message, String data});
}

/// @nodoc
class _$ComplainTermsModelCopyWithImpl<$Res, $Val extends ComplainTermsModel>
    implements $ComplainTermsModelCopyWith<$Res> {
  _$ComplainTermsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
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
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ComplainTermsModelImplCopyWith<$Res>
    implements $ComplainTermsModelCopyWith<$Res> {
  factory _$$ComplainTermsModelImplCopyWith(_$ComplainTermsModelImpl value,
          $Res Function(_$ComplainTermsModelImpl) then) =
      __$$ComplainTermsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, String data});
}

/// @nodoc
class __$$ComplainTermsModelImplCopyWithImpl<$Res>
    extends _$ComplainTermsModelCopyWithImpl<$Res, _$ComplainTermsModelImpl>
    implements _$$ComplainTermsModelImplCopyWith<$Res> {
  __$$ComplainTermsModelImplCopyWithImpl(_$ComplainTermsModelImpl _value,
      $Res Function(_$ComplainTermsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$ComplainTermsModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ComplainTermsModelImpl implements _ComplainTermsModel {
  const _$ComplainTermsModelImpl(
      {this.status = false, this.message = "", this.data = ""});

  factory _$ComplainTermsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ComplainTermsModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String data;

  @override
  String toString() {
    return 'ComplainTermsModel(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComplainTermsModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ComplainTermsModelImplCopyWith<_$ComplainTermsModelImpl> get copyWith =>
      __$$ComplainTermsModelImplCopyWithImpl<_$ComplainTermsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ComplainTermsModelImplToJson(
      this,
    );
  }
}

abstract class _ComplainTermsModel implements ComplainTermsModel {
  const factory _ComplainTermsModel(
      {final bool status,
      final String message,
      final String data}) = _$ComplainTermsModelImpl;

  factory _ComplainTermsModel.fromJson(Map<String, dynamic> json) =
      _$ComplainTermsModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  String get data;
  @override
  @JsonKey(ignore: true)
  _$$ComplainTermsModelImplCopyWith<_$ComplainTermsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
