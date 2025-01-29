// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_order_pdf_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PendingOrderPdfModel _$PendingOrderPdfModelFromJson(Map<String, dynamic> json) {
  return _PendingOrderPdfModel.fromJson(json);
}

/// @nodoc
mixin _$PendingOrderPdfModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get pdf_path => throw _privateConstructorUsedError;
  String get excel_path => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PendingOrderPdfModelCopyWith<PendingOrderPdfModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PendingOrderPdfModelCopyWith<$Res> {
  factory $PendingOrderPdfModelCopyWith(PendingOrderPdfModel value,
          $Res Function(PendingOrderPdfModel) then) =
      _$PendingOrderPdfModelCopyWithImpl<$Res, PendingOrderPdfModel>;
  @useResult
  $Res call({bool status, String message, String pdf_path, String excel_path});
}

/// @nodoc
class _$PendingOrderPdfModelCopyWithImpl<$Res,
        $Val extends PendingOrderPdfModel>
    implements $PendingOrderPdfModelCopyWith<$Res> {
  _$PendingOrderPdfModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? pdf_path = null,
    Object? excel_path = null,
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
      pdf_path: null == pdf_path
          ? _value.pdf_path
          : pdf_path // ignore: cast_nullable_to_non_nullable
              as String,
      excel_path: null == excel_path
          ? _value.excel_path
          : excel_path // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PendingOrderPdfModelImplCopyWith<$Res>
    implements $PendingOrderPdfModelCopyWith<$Res> {
  factory _$$PendingOrderPdfModelImplCopyWith(_$PendingOrderPdfModelImpl value,
          $Res Function(_$PendingOrderPdfModelImpl) then) =
      __$$PendingOrderPdfModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, String pdf_path, String excel_path});
}

/// @nodoc
class __$$PendingOrderPdfModelImplCopyWithImpl<$Res>
    extends _$PendingOrderPdfModelCopyWithImpl<$Res, _$PendingOrderPdfModelImpl>
    implements _$$PendingOrderPdfModelImplCopyWith<$Res> {
  __$$PendingOrderPdfModelImplCopyWithImpl(_$PendingOrderPdfModelImpl _value,
      $Res Function(_$PendingOrderPdfModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? pdf_path = null,
    Object? excel_path = null,
  }) {
    return _then(_$PendingOrderPdfModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      pdf_path: null == pdf_path
          ? _value.pdf_path
          : pdf_path // ignore: cast_nullable_to_non_nullable
              as String,
      excel_path: null == excel_path
          ? _value.excel_path
          : excel_path // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PendingOrderPdfModelImpl implements _PendingOrderPdfModel {
  const _$PendingOrderPdfModelImpl(
      {this.status = false,
      this.message = "",
      this.pdf_path = "",
      this.excel_path = ""});

  factory _$PendingOrderPdfModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PendingOrderPdfModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String pdf_path;
  @override
  @JsonKey()
  final String excel_path;

  @override
  String toString() {
    return 'PendingOrderPdfModel(status: $status, message: $message, pdf_path: $pdf_path, excel_path: $excel_path)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PendingOrderPdfModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.pdf_path, pdf_path) ||
                other.pdf_path == pdf_path) &&
            (identical(other.excel_path, excel_path) ||
                other.excel_path == excel_path));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, status, message, pdf_path, excel_path);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PendingOrderPdfModelImplCopyWith<_$PendingOrderPdfModelImpl>
      get copyWith =>
          __$$PendingOrderPdfModelImplCopyWithImpl<_$PendingOrderPdfModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PendingOrderPdfModelImplToJson(
      this,
    );
  }
}

abstract class _PendingOrderPdfModel implements PendingOrderPdfModel {
  const factory _PendingOrderPdfModel(
      {final bool status,
      final String message,
      final String pdf_path,
      final String excel_path}) = _$PendingOrderPdfModelImpl;

  factory _PendingOrderPdfModel.fromJson(Map<String, dynamic> json) =
      _$PendingOrderPdfModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  String get pdf_path;
  @override
  String get excel_path;
  @override
  @JsonKey(ignore: true)
  _$$PendingOrderPdfModelImplCopyWith<_$PendingOrderPdfModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
