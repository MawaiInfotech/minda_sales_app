// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remove_cart_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RemoveCartItemModel _$RemoveCartItemModelFromJson(Map<String, dynamic> json) {
  return _RemoveCartItemModel.fromJson(json);
}

/// @nodoc
mixin _$RemoveCartItemModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RemoveCartItemModelCopyWith<RemoveCartItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RemoveCartItemModelCopyWith<$Res> {
  factory $RemoveCartItemModelCopyWith(
          RemoveCartItemModel value, $Res Function(RemoveCartItemModel) then) =
      _$RemoveCartItemModelCopyWithImpl<$Res, RemoveCartItemModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$RemoveCartItemModelCopyWithImpl<$Res, $Val extends RemoveCartItemModel>
    implements $RemoveCartItemModelCopyWith<$Res> {
  _$RemoveCartItemModelCopyWithImpl(this._value, this._then);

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
abstract class _$$RemoveCartItemModelImplCopyWith<$Res>
    implements $RemoveCartItemModelCopyWith<$Res> {
  factory _$$RemoveCartItemModelImplCopyWith(_$RemoveCartItemModelImpl value,
          $Res Function(_$RemoveCartItemModelImpl) then) =
      __$$RemoveCartItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$RemoveCartItemModelImplCopyWithImpl<$Res>
    extends _$RemoveCartItemModelCopyWithImpl<$Res, _$RemoveCartItemModelImpl>
    implements _$$RemoveCartItemModelImplCopyWith<$Res> {
  __$$RemoveCartItemModelImplCopyWithImpl(_$RemoveCartItemModelImpl _value,
      $Res Function(_$RemoveCartItemModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$RemoveCartItemModelImpl(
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
class _$RemoveCartItemModelImpl implements _RemoveCartItemModel {
  const _$RemoveCartItemModelImpl({this.status = false, this.message = ""});

  factory _$RemoveCartItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RemoveCartItemModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'RemoveCartItemModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RemoveCartItemModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RemoveCartItemModelImplCopyWith<_$RemoveCartItemModelImpl> get copyWith =>
      __$$RemoveCartItemModelImplCopyWithImpl<_$RemoveCartItemModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RemoveCartItemModelImplToJson(
      this,
    );
  }
}

abstract class _RemoveCartItemModel implements RemoveCartItemModel {
  const factory _RemoveCartItemModel(
      {final bool status, final String message}) = _$RemoveCartItemModelImpl;

  factory _RemoveCartItemModel.fromJson(Map<String, dynamic> json) =
      _$RemoveCartItemModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$RemoveCartItemModelImplCopyWith<_$RemoveCartItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
