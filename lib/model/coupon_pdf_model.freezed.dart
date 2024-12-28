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

CouponPdfDownloadMode _$CouponPdfDownloadModeFromJson(
    Map<String, dynamic> json) {
  return _CouponPdfDownloadMode.fromJson(json);
}

/// @nodoc
mixin _$CouponPdfDownloadMode {
  String get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get download_url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CouponPdfDownloadModeCopyWith<CouponPdfDownloadMode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CouponPdfDownloadModeCopyWith<$Res> {
  factory $CouponPdfDownloadModeCopyWith(CouponPdfDownloadMode value,
          $Res Function(CouponPdfDownloadMode) then) =
      _$CouponPdfDownloadModeCopyWithImpl<$Res, CouponPdfDownloadMode>;
  @useResult
  $Res call({String status, String message, String download_url});
}

/// @nodoc
class _$CouponPdfDownloadModeCopyWithImpl<$Res,
        $Val extends CouponPdfDownloadMode>
    implements $CouponPdfDownloadModeCopyWith<$Res> {
  _$CouponPdfDownloadModeCopyWithImpl(this._value, this._then);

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
              as String,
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
abstract class _$$CouponPdfDownloadModeImplCopyWith<$Res>
    implements $CouponPdfDownloadModeCopyWith<$Res> {
  factory _$$CouponPdfDownloadModeImplCopyWith(
          _$CouponPdfDownloadModeImpl value,
          $Res Function(_$CouponPdfDownloadModeImpl) then) =
      __$$CouponPdfDownloadModeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status, String message, String download_url});
}

/// @nodoc
class __$$CouponPdfDownloadModeImplCopyWithImpl<$Res>
    extends _$CouponPdfDownloadModeCopyWithImpl<$Res,
        _$CouponPdfDownloadModeImpl>
    implements _$$CouponPdfDownloadModeImplCopyWith<$Res> {
  __$$CouponPdfDownloadModeImplCopyWithImpl(_$CouponPdfDownloadModeImpl _value,
      $Res Function(_$CouponPdfDownloadModeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? download_url = null,
  }) {
    return _then(_$CouponPdfDownloadModeImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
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
class _$CouponPdfDownloadModeImpl implements _CouponPdfDownloadMode {
  const _$CouponPdfDownloadModeImpl(
      {this.status = "", this.message = "", this.download_url = ""});

  factory _$CouponPdfDownloadModeImpl.fromJson(Map<String, dynamic> json) =>
      _$$CouponPdfDownloadModeImplFromJson(json);

  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String download_url;

  @override
  String toString() {
    return 'CouponPdfDownloadMode(status: $status, message: $message, download_url: $download_url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CouponPdfDownloadModeImpl &&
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
  _$$CouponPdfDownloadModeImplCopyWith<_$CouponPdfDownloadModeImpl>
      get copyWith => __$$CouponPdfDownloadModeImplCopyWithImpl<
          _$CouponPdfDownloadModeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CouponPdfDownloadModeImplToJson(
      this,
    );
  }
}

abstract class _CouponPdfDownloadMode implements CouponPdfDownloadMode {
  const factory _CouponPdfDownloadMode(
      {final String status,
      final String message,
      final String download_url}) = _$CouponPdfDownloadModeImpl;

  factory _CouponPdfDownloadMode.fromJson(Map<String, dynamic> json) =
      _$CouponPdfDownloadModeImpl.fromJson;

  @override
  String get status;
  @override
  String get message;
  @override
  String get download_url;
  @override
  @JsonKey(ignore: true)
  _$$CouponPdfDownloadModeImplCopyWith<_$CouponPdfDownloadModeImpl>
      get copyWith => throw _privateConstructorUsedError;
}
