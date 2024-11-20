// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'find_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FindLocationModel _$FindLocationModelFromJson(Map<String, dynamic> json) {
  return _FindLocationModel.fromJson(json);
}

/// @nodoc
mixin _$FindLocationModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FindLocationModelCopyWith<FindLocationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FindLocationModelCopyWith<$Res> {
  factory $FindLocationModelCopyWith(
          FindLocationModel value, $Res Function(FindLocationModel) then) =
      _$FindLocationModelCopyWithImpl<$Res, FindLocationModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$FindLocationModelCopyWithImpl<$Res, $Val extends FindLocationModel>
    implements $FindLocationModelCopyWith<$Res> {
  _$FindLocationModelCopyWithImpl(this._value, this._then);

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
abstract class _$$FindLocationModelImplCopyWith<$Res>
    implements $FindLocationModelCopyWith<$Res> {
  factory _$$FindLocationModelImplCopyWith(_$FindLocationModelImpl value,
          $Res Function(_$FindLocationModelImpl) then) =
      __$$FindLocationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$FindLocationModelImplCopyWithImpl<$Res>
    extends _$FindLocationModelCopyWithImpl<$Res, _$FindLocationModelImpl>
    implements _$$FindLocationModelImplCopyWith<$Res> {
  __$$FindLocationModelImplCopyWithImpl(_$FindLocationModelImpl _value,
      $Res Function(_$FindLocationModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$FindLocationModelImpl(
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
class _$FindLocationModelImpl implements _FindLocationModel {
  const _$FindLocationModelImpl({this.status = false, this.message = ""});

  factory _$FindLocationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FindLocationModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'FindLocationModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FindLocationModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FindLocationModelImplCopyWith<_$FindLocationModelImpl> get copyWith =>
      __$$FindLocationModelImplCopyWithImpl<_$FindLocationModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FindLocationModelImplToJson(
      this,
    );
  }
}

abstract class _FindLocationModel implements FindLocationModel {
  const factory _FindLocationModel({final bool status, final String message}) =
      _$FindLocationModelImpl;

  factory _FindLocationModel.fromJson(Map<String, dynamic> json) =
      _$FindLocationModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FindLocationModelImplCopyWith<_$FindLocationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
