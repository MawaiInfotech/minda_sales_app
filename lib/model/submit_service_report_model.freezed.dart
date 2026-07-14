// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_service_report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubmitServiceReportModel _$SubmitServiceReportModelFromJson(
    Map<String, dynamic> json) {
  return _SubmitServiceReportModel.fromJson(json);
}

/// @nodoc
mixin _$SubmitServiceReportModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get mobile_no => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SubmitServiceReportModelCopyWith<SubmitServiceReportModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmitServiceReportModelCopyWith<$Res> {
  factory $SubmitServiceReportModelCopyWith(SubmitServiceReportModel value,
          $Res Function(SubmitServiceReportModel) then) =
      _$SubmitServiceReportModelCopyWithImpl<$Res, SubmitServiceReportModel>;
  @useResult
  $Res call({bool status, String message, String mobile_no, int id});
}

/// @nodoc
class _$SubmitServiceReportModelCopyWithImpl<$Res,
        $Val extends SubmitServiceReportModel>
    implements $SubmitServiceReportModelCopyWith<$Res> {
  _$SubmitServiceReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? mobile_no = null,
    Object? id = null,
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
      mobile_no: null == mobile_no
          ? _value.mobile_no
          : mobile_no // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubmitServiceReportModelImplCopyWith<$Res>
    implements $SubmitServiceReportModelCopyWith<$Res> {
  factory _$$SubmitServiceReportModelImplCopyWith(
          _$SubmitServiceReportModelImpl value,
          $Res Function(_$SubmitServiceReportModelImpl) then) =
      __$$SubmitServiceReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, String mobile_no, int id});
}

/// @nodoc
class __$$SubmitServiceReportModelImplCopyWithImpl<$Res>
    extends _$SubmitServiceReportModelCopyWithImpl<$Res,
        _$SubmitServiceReportModelImpl>
    implements _$$SubmitServiceReportModelImplCopyWith<$Res> {
  __$$SubmitServiceReportModelImplCopyWithImpl(
      _$SubmitServiceReportModelImpl _value,
      $Res Function(_$SubmitServiceReportModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? mobile_no = null,
    Object? id = null,
  }) {
    return _then(_$SubmitServiceReportModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      mobile_no: null == mobile_no
          ? _value.mobile_no
          : mobile_no // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubmitServiceReportModelImpl implements _SubmitServiceReportModel {
  const _$SubmitServiceReportModelImpl(
      {this.status = false,
      this.message = "",
      this.mobile_no = "",
      this.id = 0});

  factory _$SubmitServiceReportModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmitServiceReportModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String mobile_no;
  @override
  @JsonKey()
  final int id;

  @override
  String toString() {
    return 'SubmitServiceReportModel(status: $status, message: $message, mobile_no: $mobile_no, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmitServiceReportModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.mobile_no, mobile_no) ||
                other.mobile_no == mobile_no) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, mobile_no, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmitServiceReportModelImplCopyWith<_$SubmitServiceReportModelImpl>
      get copyWith => __$$SubmitServiceReportModelImplCopyWithImpl<
          _$SubmitServiceReportModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmitServiceReportModelImplToJson(
      this,
    );
  }
}

abstract class _SubmitServiceReportModel implements SubmitServiceReportModel {
  const factory _SubmitServiceReportModel(
      {final bool status,
      final String message,
      final String mobile_no,
      final int id}) = _$SubmitServiceReportModelImpl;

  factory _SubmitServiceReportModel.fromJson(Map<String, dynamic> json) =
      _$SubmitServiceReportModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  String get mobile_no;
  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$SubmitServiceReportModelImplCopyWith<_$SubmitServiceReportModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
