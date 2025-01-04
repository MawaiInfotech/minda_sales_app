// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_pdf_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CouponPdfDownloadModel _$CouponPdfDownloadModelFromJson(
    Map<String, dynamic> json) {
  return _CouponPdfDownloadModel.fromJson(json);
}

/// @nodoc
mixin _$CouponPdfDownloadModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get download_url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CouponPdfDownloadModelCopyWith<CouponPdfDownloadModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CouponPdfDownloadModelCopyWith<$Res> {
  factory $CouponPdfDownloadModelCopyWith(CouponPdfDownloadModel value,
          $Res Function(CouponPdfDownloadModel) then) =
      _$CouponPdfDownloadModelCopyWithImpl<$Res, CouponPdfDownloadModel>;
  @useResult
  $Res call({bool status, String message, String download_url});
}

/// @nodoc
class _$CouponPdfDownloadModelCopyWithImpl<$Res,
        $Val extends CouponPdfDownloadModel>
    implements $CouponPdfDownloadModelCopyWith<$Res> {
  _$CouponPdfDownloadModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? download_url = null,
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
      download_url: null == download_url
          ? _value.download_url
          : download_url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CouponPdfDownloadModelImplCopyWith<$Res>
    implements $CouponPdfDownloadModelCopyWith<$Res> {
  factory _$$CouponPdfDownloadModelImplCopyWith(
          _$CouponPdfDownloadModelImpl value,
          $Res Function(_$CouponPdfDownloadModelImpl) then) =
      __$$CouponPdfDownloadModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, String download_url});
}

/// @nodoc
class __$$CouponPdfDownloadModelImplCopyWithImpl<$Res>
    extends _$CouponPdfDownloadModelCopyWithImpl<$Res,
        _$CouponPdfDownloadModelImpl>
    implements _$$CouponPdfDownloadModelImplCopyWith<$Res> {
  __$$CouponPdfDownloadModelImplCopyWithImpl(
      _$CouponPdfDownloadModelImpl _value,
      $Res Function(_$CouponPdfDownloadModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? download_url = null,
  }) {
    return _then(_$CouponPdfDownloadModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      download_url: null == download_url
          ? _value.download_url
          : download_url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CouponPdfDownloadModelImpl implements _CouponPdfDownloadModel {
  const _$CouponPdfDownloadModelImpl(
      {this.status = false, this.message = "", this.download_url = ""});

  factory _$CouponPdfDownloadModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CouponPdfDownloadModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String download_url;

  @override
  String toString() {
    return 'CouponPdfDownloadModel(status: $status, message: $message, download_url: $download_url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CouponPdfDownloadModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.download_url, download_url) ||
                other.download_url == download_url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, download_url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CouponPdfDownloadModelImplCopyWith<_$CouponPdfDownloadModelImpl>
      get copyWith => __$$CouponPdfDownloadModelImplCopyWithImpl<
          _$CouponPdfDownloadModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CouponPdfDownloadModelImplToJson(
      this,
    );
  }
}

abstract class _CouponPdfDownloadModel implements CouponPdfDownloadModel {
  const factory _CouponPdfDownloadModel(
      {final bool status,
      final String message,
      final String download_url}) = _$CouponPdfDownloadModelImpl;

  factory _CouponPdfDownloadModel.fromJson(Map<String, dynamic> json) =
      _$CouponPdfDownloadModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  String get download_url;
  @override
  @JsonKey(ignore: true)
  _$$CouponPdfDownloadModelImplCopyWith<_$CouponPdfDownloadModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
