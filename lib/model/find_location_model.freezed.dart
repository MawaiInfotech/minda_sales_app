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
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

FindLocationModel _$FindLocationModelFromJson(Map<String, dynamic> json) {
  return _FindLocationModel.fromJson(json);
}

/// @nodoc
mixin _$FindLocationModel {
  String get address => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  String get time => throw _privateConstructorUsedError;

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
  $Res call({String address, String date, String time});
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
    Object? address = null,
    Object? date = null,
    Object? time = null,
  }) {
    return _then(_value.copyWith(
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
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
  $Res call({String address, String date, String time});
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
    Object? address = null,
    Object? date = null,
    Object? time = null,
  }) {
    return _then(_$FindLocationModelImpl(
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FindLocationModelImpl implements _FindLocationModel {
  const _$FindLocationModelImpl(
      {this.address = "", this.date = "", this.time = ""});

  factory _$FindLocationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FindLocationModelImplFromJson(json);

  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String date;
  @override
  @JsonKey()
  final String time;

  @override
  String toString() {
    return 'FindLocationModel(address: $address, date: $date, time: $time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FindLocationModelImpl &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.time, time) || other.time == time));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, address, date, time);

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
  const factory _FindLocationModel(
      {final String address,
      final String date,
      final String time}) = _$FindLocationModelImpl;

  factory _FindLocationModel.fromJson(Map<String, dynamic> json) =
      _$FindLocationModelImpl.fromJson;

  @override
  String get address;
  @override
  String get date;
  @override
  String get time;
  @override
  @JsonKey(ignore: true)
  _$$FindLocationModelImplCopyWith<_$FindLocationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
