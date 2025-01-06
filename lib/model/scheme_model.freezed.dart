// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheme_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SchemeModel _$SchemeModelFromJson(Map<String, dynamic> json) {
  return _SchemeModel.fromJson(json);
}

/// @nodoc
mixin _$SchemeModel {
  @JsonKey(name: "schemeid")
  String get schemeId => throw _privateConstructorUsedError;
  @JsonKey(name: "scheme_name")
  String get schemeName => throw _privateConstructorUsedError;
  @JsonKey(name: "prod_id")
  String get prodId => throw _privateConstructorUsedError;
  @JsonKey(name: "remark")
  String get remark => throw _privateConstructorUsedError;
  @JsonKey(name: "frm_dt")
  String get fromDate => throw _privateConstructorUsedError;
  @JsonKey(name: "to_dt")
  String get toDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SchemeModelCopyWith<SchemeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SchemeModelCopyWith<$Res> {
  factory $SchemeModelCopyWith(
          SchemeModel value, $Res Function(SchemeModel) then) =
      _$SchemeModelCopyWithImpl<$Res, SchemeModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "schemeid") String schemeId,
      @JsonKey(name: "scheme_name") String schemeName,
      @JsonKey(name: "prod_id") String prodId,
      @JsonKey(name: "remark") String remark,
      @JsonKey(name: "frm_dt") String fromDate,
      @JsonKey(name: "to_dt") String toDate});
}

/// @nodoc
class _$SchemeModelCopyWithImpl<$Res, $Val extends SchemeModel>
    implements $SchemeModelCopyWith<$Res> {
  _$SchemeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schemeId = null,
    Object? schemeName = null,
    Object? prodId = null,
    Object? remark = null,
    Object? fromDate = null,
    Object? toDate = null,
  }) {
    return _then(_value.copyWith(
      schemeId: null == schemeId
          ? _value.schemeId
          : schemeId // ignore: cast_nullable_to_non_nullable
              as String,
      schemeName: null == schemeName
          ? _value.schemeName
          : schemeName // ignore: cast_nullable_to_non_nullable
              as String,
      prodId: null == prodId
          ? _value.prodId
          : prodId // ignore: cast_nullable_to_non_nullable
              as String,
      remark: null == remark
          ? _value.remark
          : remark // ignore: cast_nullable_to_non_nullable
              as String,
      fromDate: null == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as String,
      toDate: null == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SchemeModelImplCopyWith<$Res>
    implements $SchemeModelCopyWith<$Res> {
  factory _$$SchemeModelImplCopyWith(
          _$SchemeModelImpl value, $Res Function(_$SchemeModelImpl) then) =
      __$$SchemeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "schemeid") String schemeId,
      @JsonKey(name: "scheme_name") String schemeName,
      @JsonKey(name: "prod_id") String prodId,
      @JsonKey(name: "remark") String remark,
      @JsonKey(name: "frm_dt") String fromDate,
      @JsonKey(name: "to_dt") String toDate});
}

/// @nodoc
class __$$SchemeModelImplCopyWithImpl<$Res>
    extends _$SchemeModelCopyWithImpl<$Res, _$SchemeModelImpl>
    implements _$$SchemeModelImplCopyWith<$Res> {
  __$$SchemeModelImplCopyWithImpl(
      _$SchemeModelImpl _value, $Res Function(_$SchemeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schemeId = null,
    Object? schemeName = null,
    Object? prodId = null,
    Object? remark = null,
    Object? fromDate = null,
    Object? toDate = null,
  }) {
    return _then(_$SchemeModelImpl(
      schemeId: null == schemeId
          ? _value.schemeId
          : schemeId // ignore: cast_nullable_to_non_nullable
              as String,
      schemeName: null == schemeName
          ? _value.schemeName
          : schemeName // ignore: cast_nullable_to_non_nullable
              as String,
      prodId: null == prodId
          ? _value.prodId
          : prodId // ignore: cast_nullable_to_non_nullable
              as String,
      remark: null == remark
          ? _value.remark
          : remark // ignore: cast_nullable_to_non_nullable
              as String,
      fromDate: null == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as String,
      toDate: null == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SchemeModelImpl implements _SchemeModel {
  const _$SchemeModelImpl(
      {@JsonKey(name: "schemeid") this.schemeId = "",
      @JsonKey(name: "scheme_name") this.schemeName = "",
      @JsonKey(name: "prod_id") this.prodId = "",
      @JsonKey(name: "remark") this.remark = "",
      @JsonKey(name: "frm_dt") this.fromDate = "",
      @JsonKey(name: "to_dt") this.toDate = ""});

  factory _$SchemeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SchemeModelImplFromJson(json);

  @override
  @JsonKey(name: "schemeid")
  final String schemeId;
  @override
  @JsonKey(name: "scheme_name")
  final String schemeName;
  @override
  @JsonKey(name: "prod_id")
  final String prodId;
  @override
  @JsonKey(name: "remark")
  final String remark;
  @override
  @JsonKey(name: "frm_dt")
  final String fromDate;
  @override
  @JsonKey(name: "to_dt")
  final String toDate;

  @override
  String toString() {
    return 'SchemeModel(schemeId: $schemeId, schemeName: $schemeName, prodId: $prodId, remark: $remark, fromDate: $fromDate, toDate: $toDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SchemeModelImpl &&
            (identical(other.schemeId, schemeId) ||
                other.schemeId == schemeId) &&
            (identical(other.schemeName, schemeName) ||
                other.schemeName == schemeName) &&
            (identical(other.prodId, prodId) || other.prodId == prodId) &&
            (identical(other.remark, remark) || other.remark == remark) &&
            (identical(other.fromDate, fromDate) ||
                other.fromDate == fromDate) &&
            (identical(other.toDate, toDate) || other.toDate == toDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, schemeId, schemeName, prodId, remark, fromDate, toDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SchemeModelImplCopyWith<_$SchemeModelImpl> get copyWith =>
      __$$SchemeModelImplCopyWithImpl<_$SchemeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SchemeModelImplToJson(
      this,
    );
  }
}

abstract class _SchemeModel implements SchemeModel {
  const factory _SchemeModel(
      {@JsonKey(name: "schemeid") final String schemeId,
      @JsonKey(name: "scheme_name") final String schemeName,
      @JsonKey(name: "prod_id") final String prodId,
      @JsonKey(name: "remark") final String remark,
      @JsonKey(name: "frm_dt") final String fromDate,
      @JsonKey(name: "to_dt") final String toDate}) = _$SchemeModelImpl;

  factory _SchemeModel.fromJson(Map<String, dynamic> json) =
      _$SchemeModelImpl.fromJson;

  @override
  @JsonKey(name: "schemeid")
  String get schemeId;
  @override
  @JsonKey(name: "scheme_name")
  String get schemeName;
  @override
  @JsonKey(name: "prod_id")
  String get prodId;
  @override
  @JsonKey(name: "remark")
  String get remark;
  @override
  @JsonKey(name: "frm_dt")
  String get fromDate;
  @override
  @JsonKey(name: "to_dt")
  String get toDate;
  @override
  @JsonKey(ignore: true)
  _$$SchemeModelImplCopyWith<_$SchemeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
