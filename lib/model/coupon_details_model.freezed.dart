// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CouponDetailsModel _$CouponDetailsModelFromJson(Map<String, dynamic> json) {
  return _CouponDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$CouponDetailsModel {
  String get id => throw _privateConstructorUsedError;
  String get cupon_id => throw _privateConstructorUsedError;
  String get scan_ststus => throw _privateConstructorUsedError;
  String get view_no => throw _privateConstructorUsedError;
  String get cou_type => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CouponDetailsModelCopyWith<CouponDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CouponDetailsModelCopyWith<$Res> {
  factory $CouponDetailsModelCopyWith(
          CouponDetailsModel value, $Res Function(CouponDetailsModel) then) =
      _$CouponDetailsModelCopyWithImpl<$Res, CouponDetailsModel>;
  @useResult
  $Res call(
      {String id,
      String cupon_id,
      String scan_ststus,
      String view_no,
      String cou_type,
      String title});
}

/// @nodoc
class _$CouponDetailsModelCopyWithImpl<$Res, $Val extends CouponDetailsModel>
    implements $CouponDetailsModelCopyWith<$Res> {
  _$CouponDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cupon_id = null,
    Object? scan_ststus = null,
    Object? view_no = null,
    Object? cou_type = null,
    Object? title = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cupon_id: null == cupon_id
          ? _value.cupon_id
          : cupon_id // ignore: cast_nullable_to_non_nullable
              as String,
      scan_ststus: null == scan_ststus
          ? _value.scan_ststus
          : scan_ststus // ignore: cast_nullable_to_non_nullable
              as String,
      view_no: null == view_no
          ? _value.view_no
          : view_no // ignore: cast_nullable_to_non_nullable
              as String,
      cou_type: null == cou_type
          ? _value.cou_type
          : cou_type // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CouponDetailsModelImplCopyWith<$Res>
    implements $CouponDetailsModelCopyWith<$Res> {
  factory _$$CouponDetailsModelImplCopyWith(_$CouponDetailsModelImpl value,
          $Res Function(_$CouponDetailsModelImpl) then) =
      __$$CouponDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String cupon_id,
      String scan_ststus,
      String view_no,
      String cou_type,
      String title});
}

/// @nodoc
class __$$CouponDetailsModelImplCopyWithImpl<$Res>
    extends _$CouponDetailsModelCopyWithImpl<$Res, _$CouponDetailsModelImpl>
    implements _$$CouponDetailsModelImplCopyWith<$Res> {
  __$$CouponDetailsModelImplCopyWithImpl(_$CouponDetailsModelImpl _value,
      $Res Function(_$CouponDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cupon_id = null,
    Object? scan_ststus = null,
    Object? view_no = null,
    Object? cou_type = null,
    Object? title = null,
  }) {
    return _then(_$CouponDetailsModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cupon_id: null == cupon_id
          ? _value.cupon_id
          : cupon_id // ignore: cast_nullable_to_non_nullable
              as String,
      scan_ststus: null == scan_ststus
          ? _value.scan_ststus
          : scan_ststus // ignore: cast_nullable_to_non_nullable
              as String,
      view_no: null == view_no
          ? _value.view_no
          : view_no // ignore: cast_nullable_to_non_nullable
              as String,
      cou_type: null == cou_type
          ? _value.cou_type
          : cou_type // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CouponDetailsModelImpl implements _CouponDetailsModel {
  const _$CouponDetailsModelImpl(
      {this.id = "",
      this.cupon_id = "",
      this.scan_ststus = "",
      this.view_no = "",
      this.cou_type = "",
      this.title = ""});

  factory _$CouponDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CouponDetailsModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String cupon_id;
  @override
  @JsonKey()
  final String scan_ststus;
  @override
  @JsonKey()
  final String view_no;
  @override
  @JsonKey()
  final String cou_type;
  @override
  @JsonKey()
  final String title;

  @override
  String toString() {
    return 'CouponDetailsModel(id: $id, cupon_id: $cupon_id, scan_ststus: $scan_ststus, view_no: $view_no, cou_type: $cou_type, title: $title)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CouponDetailsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.cupon_id, cupon_id) ||
                other.cupon_id == cupon_id) &&
            (identical(other.scan_ststus, scan_ststus) ||
                other.scan_ststus == scan_ststus) &&
            (identical(other.view_no, view_no) || other.view_no == view_no) &&
            (identical(other.cou_type, cou_type) ||
                other.cou_type == cou_type) &&
            (identical(other.title, title) || other.title == title));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, cupon_id, scan_ststus, view_no, cou_type, title);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CouponDetailsModelImplCopyWith<_$CouponDetailsModelImpl> get copyWith =>
      __$$CouponDetailsModelImplCopyWithImpl<_$CouponDetailsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CouponDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _CouponDetailsModel implements CouponDetailsModel {
  const factory _CouponDetailsModel(
      {final String id,
      final String cupon_id,
      final String scan_ststus,
      final String view_no,
      final String cou_type,
      final String title}) = _$CouponDetailsModelImpl;

  factory _CouponDetailsModel.fromJson(Map<String, dynamic> json) =
      _$CouponDetailsModelImpl.fromJson;

  @override
  String get id;
  @override
  String get cupon_id;
  @override
  String get scan_ststus;
  @override
  String get view_no;
  @override
  String get cou_type;
  @override
  String get title;
  @override
  @JsonKey(ignore: true)
  _$$CouponDetailsModelImplCopyWith<_$CouponDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
