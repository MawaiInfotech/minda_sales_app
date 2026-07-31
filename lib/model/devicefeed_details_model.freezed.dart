// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'devicefeed_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeviceFeedDetailsModel _$DeviceFeedDetailsModelFromJson(
    Map<String, dynamic> json) {
  return _DeviceFeedDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$DeviceFeedDetailsModel {
  @JsonKey(name: "keycount")
  String get keyCount => throw _privateConstructorUsedError;
  @JsonKey(name: "energy")
  String get energy => throw _privateConstructorUsedError;
  @JsonKey(name: "runtime")
  String get runtime => throw _privateConstructorUsedError;
  @JsonKey(name: "ver")
  String get version => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  String get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeviceFeedDetailsModelCopyWith<DeviceFeedDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceFeedDetailsModelCopyWith<$Res> {
  factory $DeviceFeedDetailsModelCopyWith(DeviceFeedDetailsModel value,
          $Res Function(DeviceFeedDetailsModel) then) =
      _$DeviceFeedDetailsModelCopyWithImpl<$Res, DeviceFeedDetailsModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "keycount") String keyCount,
      @JsonKey(name: "energy") String energy,
      @JsonKey(name: "runtime") String runtime,
      @JsonKey(name: "ver") String version,
      @JsonKey(name: "status") String status});
}

/// @nodoc
class _$DeviceFeedDetailsModelCopyWithImpl<$Res,
        $Val extends DeviceFeedDetailsModel>
    implements $DeviceFeedDetailsModelCopyWith<$Res> {
  _$DeviceFeedDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? keyCount = null,
    Object? energy = null,
    Object? runtime = null,
    Object? version = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      keyCount: null == keyCount
          ? _value.keyCount
          : keyCount // ignore: cast_nullable_to_non_nullable
              as String,
      energy: null == energy
          ? _value.energy
          : energy // ignore: cast_nullable_to_non_nullable
              as String,
      runtime: null == runtime
          ? _value.runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as String,
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceFeedDetailsModelImplCopyWith<$Res>
    implements $DeviceFeedDetailsModelCopyWith<$Res> {
  factory _$$DeviceFeedDetailsModelImplCopyWith(
          _$DeviceFeedDetailsModelImpl value,
          $Res Function(_$DeviceFeedDetailsModelImpl) then) =
      __$$DeviceFeedDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "keycount") String keyCount,
      @JsonKey(name: "energy") String energy,
      @JsonKey(name: "runtime") String runtime,
      @JsonKey(name: "ver") String version,
      @JsonKey(name: "status") String status});
}

/// @nodoc
class __$$DeviceFeedDetailsModelImplCopyWithImpl<$Res>
    extends _$DeviceFeedDetailsModelCopyWithImpl<$Res,
        _$DeviceFeedDetailsModelImpl>
    implements _$$DeviceFeedDetailsModelImplCopyWith<$Res> {
  __$$DeviceFeedDetailsModelImplCopyWithImpl(
      _$DeviceFeedDetailsModelImpl _value,
      $Res Function(_$DeviceFeedDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? keyCount = null,
    Object? energy = null,
    Object? runtime = null,
    Object? version = null,
    Object? status = null,
  }) {
    return _then(_$DeviceFeedDetailsModelImpl(
      keyCount: null == keyCount
          ? _value.keyCount
          : keyCount // ignore: cast_nullable_to_non_nullable
              as String,
      energy: null == energy
          ? _value.energy
          : energy // ignore: cast_nullable_to_non_nullable
              as String,
      runtime: null == runtime
          ? _value.runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as String,
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceFeedDetailsModelImpl implements _DeviceFeedDetailsModel {
  const _$DeviceFeedDetailsModelImpl(
      {@JsonKey(name: "keycount") this.keyCount = "",
      @JsonKey(name: "energy") this.energy = "",
      @JsonKey(name: "runtime") this.runtime = "",
      @JsonKey(name: "ver") this.version = "",
      @JsonKey(name: "status") this.status = ""});

  factory _$DeviceFeedDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceFeedDetailsModelImplFromJson(json);

  @override
  @JsonKey(name: "keycount")
  final String keyCount;
  @override
  @JsonKey(name: "energy")
  final String energy;
  @override
  @JsonKey(name: "runtime")
  final String runtime;
  @override
  @JsonKey(name: "ver")
  final String version;
  @override
  @JsonKey(name: "status")
  final String status;

  @override
  String toString() {
    return 'DeviceFeedDetailsModel(keyCount: $keyCount, energy: $energy, runtime: $runtime, version: $version, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceFeedDetailsModelImpl &&
            (identical(other.keyCount, keyCount) ||
                other.keyCount == keyCount) &&
            (identical(other.energy, energy) || other.energy == energy) &&
            (identical(other.runtime, runtime) || other.runtime == runtime) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, keyCount, energy, runtime, version, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceFeedDetailsModelImplCopyWith<_$DeviceFeedDetailsModelImpl>
      get copyWith => __$$DeviceFeedDetailsModelImplCopyWithImpl<
          _$DeviceFeedDetailsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceFeedDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _DeviceFeedDetailsModel implements DeviceFeedDetailsModel {
  const factory _DeviceFeedDetailsModel(
          {@JsonKey(name: "keycount") final String keyCount,
          @JsonKey(name: "energy") final String energy,
          @JsonKey(name: "runtime") final String runtime,
          @JsonKey(name: "ver") final String version,
          @JsonKey(name: "status") final String status}) =
      _$DeviceFeedDetailsModelImpl;

  factory _DeviceFeedDetailsModel.fromJson(Map<String, dynamic> json) =
      _$DeviceFeedDetailsModelImpl.fromJson;

  @override
  @JsonKey(name: "keycount")
  String get keyCount;
  @override
  @JsonKey(name: "energy")
  String get energy;
  @override
  @JsonKey(name: "runtime")
  String get runtime;
  @override
  @JsonKey(name: "ver")
  String get version;
  @override
  @JsonKey(name: "status")
  String get status;
  @override
  @JsonKey(ignore: true)
  _$$DeviceFeedDetailsModelImplCopyWith<_$DeviceFeedDetailsModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
