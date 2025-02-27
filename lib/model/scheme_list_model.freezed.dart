// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheme_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SchemeListModel _$SchemeListModelFromJson(Map<String, dynamic> json) {
  return _SchemeListModel.fromJson(json);
}

/// @nodoc
mixin _$SchemeListModel {
  @JsonKey(name: "scheme_name")
  String get remark => throw _privateConstructorUsedError;
  @JsonKey(name: "scheme_id")
  String get schemeid => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SchemeListModelCopyWith<SchemeListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SchemeListModelCopyWith<$Res> {
  factory $SchemeListModelCopyWith(
          SchemeListModel value, $Res Function(SchemeListModel) then) =
      _$SchemeListModelCopyWithImpl<$Res, SchemeListModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "scheme_name") String remark,
      @JsonKey(name: "scheme_id") String schemeid});
}

/// @nodoc
class _$SchemeListModelCopyWithImpl<$Res, $Val extends SchemeListModel>
    implements $SchemeListModelCopyWith<$Res> {
  _$SchemeListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? remark = null,
    Object? schemeid = null,
  }) {
    return _then(_value.copyWith(
      remark: null == remark
          ? _value.remark
          : remark // ignore: cast_nullable_to_non_nullable
              as String,
      schemeid: null == schemeid
          ? _value.schemeid
          : schemeid // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SchemeListModelImplCopyWith<$Res>
    implements $SchemeListModelCopyWith<$Res> {
  factory _$$SchemeListModelImplCopyWith(_$SchemeListModelImpl value,
          $Res Function(_$SchemeListModelImpl) then) =
      __$$SchemeListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "scheme_name") String remark,
      @JsonKey(name: "scheme_id") String schemeid});
}

/// @nodoc
class __$$SchemeListModelImplCopyWithImpl<$Res>
    extends _$SchemeListModelCopyWithImpl<$Res, _$SchemeListModelImpl>
    implements _$$SchemeListModelImplCopyWith<$Res> {
  __$$SchemeListModelImplCopyWithImpl(
      _$SchemeListModelImpl _value, $Res Function(_$SchemeListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? remark = null,
    Object? schemeid = null,
  }) {
    return _then(_$SchemeListModelImpl(
      remark: null == remark
          ? _value.remark
          : remark // ignore: cast_nullable_to_non_nullable
              as String,
      schemeid: null == schemeid
          ? _value.schemeid
          : schemeid // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SchemeListModelImpl implements _SchemeListModel {
  const _$SchemeListModelImpl(
      {@JsonKey(name: "scheme_name") this.remark = "",
      @JsonKey(name: "scheme_id") this.schemeid = ""});

  factory _$SchemeListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SchemeListModelImplFromJson(json);

  @override
  @JsonKey(name: "scheme_name")
  final String remark;
  @override
  @JsonKey(name: "scheme_id")
  final String schemeid;

  @override
  String toString() {
    return 'SchemeListModel(remark: $remark, schemeid: $schemeid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SchemeListModelImpl &&
            (identical(other.remark, remark) || other.remark == remark) &&
            (identical(other.schemeid, schemeid) ||
                other.schemeid == schemeid));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, remark, schemeid);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SchemeListModelImplCopyWith<_$SchemeListModelImpl> get copyWith =>
      __$$SchemeListModelImplCopyWithImpl<_$SchemeListModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SchemeListModelImplToJson(
      this,
    );
  }
}

abstract class _SchemeListModel implements SchemeListModel {
  const factory _SchemeListModel(
          {@JsonKey(name: "scheme_name") final String remark,
          @JsonKey(name: "scheme_id") final String schemeid}) =
      _$SchemeListModelImpl;

  factory _SchemeListModel.fromJson(Map<String, dynamic> json) =
      _$SchemeListModelImpl.fromJson;

  @override
  @JsonKey(name: "scheme_name")
  String get remark;
  @override
  @JsonKey(name: "scheme_id")
  String get schemeid;
  @override
  @JsonKey(ignore: true)
  _$$SchemeListModelImplCopyWith<_$SchemeListModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
