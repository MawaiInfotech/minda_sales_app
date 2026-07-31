// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeviceInfoModel _$DeviceInfoModelFromJson(Map<String, dynamic> json) {
  return _DeviceInfoModel.fromJson(json);
}

/// @nodoc
mixin _$DeviceInfoModel {
  @JsonKey(name: "mchinestatus")
  String get machineStatus => throw _privateConstructorUsedError;
  @JsonKey(name: "motorHealthname")
  String get motorHealthName => throw _privateConstructorUsedError;
  @JsonKey(name: "machineid")
  String get machineId => throw _privateConstructorUsedError;
  @JsonKey(name: "serialnumber")
  String get serialNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "devicefeed")
  DeviceFeedDetailsModel? get deviceFeed => throw _privateConstructorUsedError;
  @JsonKey(name: "information")
  DeviceInfoDetailsModel? get deviceInfo => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeviceInfoModelCopyWith<DeviceInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceInfoModelCopyWith<$Res> {
  factory $DeviceInfoModelCopyWith(
          DeviceInfoModel value, $Res Function(DeviceInfoModel) then) =
      _$DeviceInfoModelCopyWithImpl<$Res, DeviceInfoModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "mchinestatus") String machineStatus,
      @JsonKey(name: "motorHealthname") String motorHealthName,
      @JsonKey(name: "machineid") String machineId,
      @JsonKey(name: "serialnumber") String serialNumber,
      @JsonKey(name: "devicefeed") DeviceFeedDetailsModel? deviceFeed,
      @JsonKey(name: "information") DeviceInfoDetailsModel? deviceInfo});

  $DeviceFeedDetailsModelCopyWith<$Res>? get deviceFeed;
  $DeviceInfoDetailsModelCopyWith<$Res>? get deviceInfo;
}

/// @nodoc
class _$DeviceInfoModelCopyWithImpl<$Res, $Val extends DeviceInfoModel>
    implements $DeviceInfoModelCopyWith<$Res> {
  _$DeviceInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? machineStatus = null,
    Object? motorHealthName = null,
    Object? machineId = null,
    Object? serialNumber = null,
    Object? deviceFeed = freezed,
    Object? deviceInfo = freezed,
  }) {
    return _then(_value.copyWith(
      machineStatus: null == machineStatus
          ? _value.machineStatus
          : machineStatus // ignore: cast_nullable_to_non_nullable
              as String,
      motorHealthName: null == motorHealthName
          ? _value.motorHealthName
          : motorHealthName // ignore: cast_nullable_to_non_nullable
              as String,
      machineId: null == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String,
      serialNumber: null == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String,
      deviceFeed: freezed == deviceFeed
          ? _value.deviceFeed
          : deviceFeed // ignore: cast_nullable_to_non_nullable
              as DeviceFeedDetailsModel?,
      deviceInfo: freezed == deviceInfo
          ? _value.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as DeviceInfoDetailsModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DeviceFeedDetailsModelCopyWith<$Res>? get deviceFeed {
    if (_value.deviceFeed == null) {
      return null;
    }

    return $DeviceFeedDetailsModelCopyWith<$Res>(_value.deviceFeed!, (value) {
      return _then(_value.copyWith(deviceFeed: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $DeviceInfoDetailsModelCopyWith<$Res>? get deviceInfo {
    if (_value.deviceInfo == null) {
      return null;
    }

    return $DeviceInfoDetailsModelCopyWith<$Res>(_value.deviceInfo!, (value) {
      return _then(_value.copyWith(deviceInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DeviceInfoModelImplCopyWith<$Res>
    implements $DeviceInfoModelCopyWith<$Res> {
  factory _$$DeviceInfoModelImplCopyWith(_$DeviceInfoModelImpl value,
          $Res Function(_$DeviceInfoModelImpl) then) =
      __$$DeviceInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "mchinestatus") String machineStatus,
      @JsonKey(name: "motorHealthname") String motorHealthName,
      @JsonKey(name: "machineid") String machineId,
      @JsonKey(name: "serialnumber") String serialNumber,
      @JsonKey(name: "devicefeed") DeviceFeedDetailsModel? deviceFeed,
      @JsonKey(name: "information") DeviceInfoDetailsModel? deviceInfo});

  @override
  $DeviceFeedDetailsModelCopyWith<$Res>? get deviceFeed;
  @override
  $DeviceInfoDetailsModelCopyWith<$Res>? get deviceInfo;
}

/// @nodoc
class __$$DeviceInfoModelImplCopyWithImpl<$Res>
    extends _$DeviceInfoModelCopyWithImpl<$Res, _$DeviceInfoModelImpl>
    implements _$$DeviceInfoModelImplCopyWith<$Res> {
  __$$DeviceInfoModelImplCopyWithImpl(
      _$DeviceInfoModelImpl _value, $Res Function(_$DeviceInfoModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? machineStatus = null,
    Object? motorHealthName = null,
    Object? machineId = null,
    Object? serialNumber = null,
    Object? deviceFeed = freezed,
    Object? deviceInfo = freezed,
  }) {
    return _then(_$DeviceInfoModelImpl(
      machineStatus: null == machineStatus
          ? _value.machineStatus
          : machineStatus // ignore: cast_nullable_to_non_nullable
              as String,
      motorHealthName: null == motorHealthName
          ? _value.motorHealthName
          : motorHealthName // ignore: cast_nullable_to_non_nullable
              as String,
      machineId: null == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String,
      serialNumber: null == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String,
      deviceFeed: freezed == deviceFeed
          ? _value.deviceFeed
          : deviceFeed // ignore: cast_nullable_to_non_nullable
              as DeviceFeedDetailsModel?,
      deviceInfo: freezed == deviceInfo
          ? _value.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as DeviceInfoDetailsModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceInfoModelImpl implements _DeviceInfoModel {
  const _$DeviceInfoModelImpl(
      {@JsonKey(name: "mchinestatus") this.machineStatus = "",
      @JsonKey(name: "motorHealthname") this.motorHealthName = "",
      @JsonKey(name: "machineid") this.machineId = "",
      @JsonKey(name: "serialnumber") this.serialNumber = "",
      @JsonKey(name: "devicefeed") this.deviceFeed,
      @JsonKey(name: "information") this.deviceInfo});

  factory _$DeviceInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceInfoModelImplFromJson(json);

  @override
  @JsonKey(name: "mchinestatus")
  final String machineStatus;
  @override
  @JsonKey(name: "motorHealthname")
  final String motorHealthName;
  @override
  @JsonKey(name: "machineid")
  final String machineId;
  @override
  @JsonKey(name: "serialnumber")
  final String serialNumber;
  @override
  @JsonKey(name: "devicefeed")
  final DeviceFeedDetailsModel? deviceFeed;
  @override
  @JsonKey(name: "information")
  final DeviceInfoDetailsModel? deviceInfo;

  @override
  String toString() {
    return 'DeviceInfoModel(machineStatus: $machineStatus, motorHealthName: $motorHealthName, machineId: $machineId, serialNumber: $serialNumber, deviceFeed: $deviceFeed, deviceInfo: $deviceInfo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceInfoModelImpl &&
            (identical(other.machineStatus, machineStatus) ||
                other.machineStatus == machineStatus) &&
            (identical(other.motorHealthName, motorHealthName) ||
                other.motorHealthName == motorHealthName) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber) &&
            (identical(other.deviceFeed, deviceFeed) ||
                other.deviceFeed == deviceFeed) &&
            (identical(other.deviceInfo, deviceInfo) ||
                other.deviceInfo == deviceInfo));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, machineStatus, motorHealthName,
      machineId, serialNumber, deviceFeed, deviceInfo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceInfoModelImplCopyWith<_$DeviceInfoModelImpl> get copyWith =>
      __$$DeviceInfoModelImplCopyWithImpl<_$DeviceInfoModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceInfoModelImplToJson(
      this,
    );
  }
}

abstract class _DeviceInfoModel implements DeviceInfoModel {
  const factory _DeviceInfoModel(
      {@JsonKey(name: "mchinestatus") final String machineStatus,
      @JsonKey(name: "motorHealthname") final String motorHealthName,
      @JsonKey(name: "machineid") final String machineId,
      @JsonKey(name: "serialnumber") final String serialNumber,
      @JsonKey(name: "devicefeed") final DeviceFeedDetailsModel? deviceFeed,
      @JsonKey(name: "information")
      final DeviceInfoDetailsModel? deviceInfo}) = _$DeviceInfoModelImpl;

  factory _DeviceInfoModel.fromJson(Map<String, dynamic> json) =
      _$DeviceInfoModelImpl.fromJson;

  @override
  @JsonKey(name: "mchinestatus")
  String get machineStatus;
  @override
  @JsonKey(name: "motorHealthname")
  String get motorHealthName;
  @override
  @JsonKey(name: "machineid")
  String get machineId;
  @override
  @JsonKey(name: "serialnumber")
  String get serialNumber;
  @override
  @JsonKey(name: "devicefeed")
  DeviceFeedDetailsModel? get deviceFeed;
  @override
  @JsonKey(name: "information")
  DeviceInfoDetailsModel? get deviceInfo;
  @override
  @JsonKey(ignore: true)
  _$$DeviceInfoModelImplCopyWith<_$DeviceInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
