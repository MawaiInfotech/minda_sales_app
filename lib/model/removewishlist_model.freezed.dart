// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'removewishlist_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RemoveWishlistModel _$RemoveWishlistModelFromJson(Map<String, dynamic> json) {
  return _RemoveWishlistModel.fromJson(json);
}

/// @nodoc
mixin _$RemoveWishlistModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RemoveWishlistModelCopyWith<RemoveWishlistModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RemoveWishlistModelCopyWith<$Res> {
  factory $RemoveWishlistModelCopyWith(
          RemoveWishlistModel value, $Res Function(RemoveWishlistModel) then) =
      _$RemoveWishlistModelCopyWithImpl<$Res, RemoveWishlistModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$RemoveWishlistModelCopyWithImpl<$Res, $Val extends RemoveWishlistModel>
    implements $RemoveWishlistModelCopyWith<$Res> {
  _$RemoveWishlistModelCopyWithImpl(this._value, this._then);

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
abstract class _$$RemoveWishlistModelImplCopyWith<$Res>
    implements $RemoveWishlistModelCopyWith<$Res> {
  factory _$$RemoveWishlistModelImplCopyWith(_$RemoveWishlistModelImpl value,
          $Res Function(_$RemoveWishlistModelImpl) then) =
      __$$RemoveWishlistModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$RemoveWishlistModelImplCopyWithImpl<$Res>
    extends _$RemoveWishlistModelCopyWithImpl<$Res, _$RemoveWishlistModelImpl>
    implements _$$RemoveWishlistModelImplCopyWith<$Res> {
  __$$RemoveWishlistModelImplCopyWithImpl(_$RemoveWishlistModelImpl _value,
      $Res Function(_$RemoveWishlistModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$RemoveWishlistModelImpl(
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
class _$RemoveWishlistModelImpl implements _RemoveWishlistModel {
  const _$RemoveWishlistModelImpl({this.status = false, this.message = ""});

  factory _$RemoveWishlistModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RemoveWishlistModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'RemoveWishlistModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RemoveWishlistModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RemoveWishlistModelImplCopyWith<_$RemoveWishlistModelImpl> get copyWith =>
      __$$RemoveWishlistModelImplCopyWithImpl<_$RemoveWishlistModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RemoveWishlistModelImplToJson(
      this,
    );
  }
}

abstract class _RemoveWishlistModel implements RemoveWishlistModel {
  const factory _RemoveWishlistModel(
      {final bool status, final String message}) = _$RemoveWishlistModelImpl;

  factory _RemoveWishlistModel.fromJson(Map<String, dynamic> json) =
      _$RemoveWishlistModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$RemoveWishlistModelImplCopyWith<_$RemoveWishlistModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
