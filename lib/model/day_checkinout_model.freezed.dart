// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_checkinout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DayCheckInOutModel _$DayCheckInOutModelFromJson(Map<String, dynamic> json) {
  return _DayCheckInOutModel.fromJson(json);
}

/// @nodoc
mixin _$DayCheckInOutModel {
  @JsonKey(name: "type")
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: "date")
  String get date => throw _privateConstructorUsedError;
  @JsonKey(name: "time")
  String get startTime => throw _privateConstructorUsedError;
  @JsonKey(name: "address")
  String get startAddress => throw _privateConstructorUsedError;
  @JsonKey(name: "time1")
  String get endTime => throw _privateConstructorUsedError;
  @JsonKey(name: "address1")
  String get endAddress => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DayCheckInOutModelCopyWith<DayCheckInOutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DayCheckInOutModelCopyWith<$Res> {
  factory $DayCheckInOutModelCopyWith(
          DayCheckInOutModel value, $Res Function(DayCheckInOutModel) then) =
      _$DayCheckInOutModelCopyWithImpl<$Res, DayCheckInOutModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "type") String type,
      @JsonKey(name: "date") String date,
      @JsonKey(name: "time") String startTime,
      @JsonKey(name: "address") String startAddress,
      @JsonKey(name: "time1") String endTime,
      @JsonKey(name: "address1") String endAddress});
}

/// @nodoc
class _$DayCheckInOutModelCopyWithImpl<$Res, $Val extends DayCheckInOutModel>
    implements $DayCheckInOutModelCopyWith<$Res> {
  _$DayCheckInOutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? date = null,
    Object? startTime = null,
    Object? startAddress = null,
    Object? endTime = null,
    Object? endAddress = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      startAddress: null == startAddress
          ? _value.startAddress
          : startAddress // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      endAddress: null == endAddress
          ? _value.endAddress
          : endAddress // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DayCheckInOutModelImplCopyWith<$Res>
    implements $DayCheckInOutModelCopyWith<$Res> {
  factory _$$DayCheckInOutModelImplCopyWith(_$DayCheckInOutModelImpl value,
          $Res Function(_$DayCheckInOutModelImpl) then) =
      __$$DayCheckInOutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "type") String type,
      @JsonKey(name: "date") String date,
      @JsonKey(name: "time") String startTime,
      @JsonKey(name: "address") String startAddress,
      @JsonKey(name: "time1") String endTime,
      @JsonKey(name: "address1") String endAddress});
}

/// @nodoc
class __$$DayCheckInOutModelImplCopyWithImpl<$Res>
    extends _$DayCheckInOutModelCopyWithImpl<$Res, _$DayCheckInOutModelImpl>
    implements _$$DayCheckInOutModelImplCopyWith<$Res> {
  __$$DayCheckInOutModelImplCopyWithImpl(_$DayCheckInOutModelImpl _value,
      $Res Function(_$DayCheckInOutModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? date = null,
    Object? startTime = null,
    Object? startAddress = null,
    Object? endTime = null,
    Object? endAddress = null,
  }) {
    return _then(_$DayCheckInOutModelImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      startAddress: null == startAddress
          ? _value.startAddress
          : startAddress // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      endAddress: null == endAddress
          ? _value.endAddress
          : endAddress // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DayCheckInOutModelImpl implements _DayCheckInOutModel {
  const _$DayCheckInOutModelImpl(
      {@JsonKey(name: "type") this.type = "",
      @JsonKey(name: "date") this.date = "",
      @JsonKey(name: "time") this.startTime = "",
      @JsonKey(name: "address") this.startAddress = "",
      @JsonKey(name: "time1") this.endTime = "",
      @JsonKey(name: "address1") this.endAddress = ""});

  factory _$DayCheckInOutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DayCheckInOutModelImplFromJson(json);

  @override
  @JsonKey(name: "type")
  final String type;
  @override
  @JsonKey(name: "date")
  final String date;
  @override
  @JsonKey(name: "time")
  final String startTime;
  @override
  @JsonKey(name: "address")
  final String startAddress;
  @override
  @JsonKey(name: "time1")
  final String endTime;
  @override
  @JsonKey(name: "address1")
  final String endAddress;

  @override
  String toString() {
    return 'DayCheckInOutModel(type: $type, date: $date, startTime: $startTime, startAddress: $startAddress, endTime: $endTime, endAddress: $endAddress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DayCheckInOutModelImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.startAddress, startAddress) ||
                other.startAddress == startAddress) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.endAddress, endAddress) ||
                other.endAddress == endAddress));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, type, date, startTime, startAddress, endTime, endAddress);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DayCheckInOutModelImplCopyWith<_$DayCheckInOutModelImpl> get copyWith =>
      __$$DayCheckInOutModelImplCopyWithImpl<_$DayCheckInOutModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DayCheckInOutModelImplToJson(
      this,
    );
  }
}

abstract class _DayCheckInOutModel implements DayCheckInOutModel {
  const factory _DayCheckInOutModel(
          {@JsonKey(name: "type") final String type,
          @JsonKey(name: "date") final String date,
          @JsonKey(name: "time") final String startTime,
          @JsonKey(name: "address") final String startAddress,
          @JsonKey(name: "time1") final String endTime,
          @JsonKey(name: "address1") final String endAddress}) =
      _$DayCheckInOutModelImpl;

  factory _DayCheckInOutModel.fromJson(Map<String, dynamic> json) =
      _$DayCheckInOutModelImpl.fromJson;

  @override
  @JsonKey(name: "type")
  String get type;
  @override
  @JsonKey(name: "date")
  String get date;
  @override
  @JsonKey(name: "time")
  String get startTime;
  @override
  @JsonKey(name: "address")
  String get startAddress;
  @override
  @JsonKey(name: "time1")
  String get endTime;
  @override
  @JsonKey(name: "address1")
  String get endAddress;
  @override
  @JsonKey(ignore: true)
  _$$DayCheckInOutModelImplCopyWith<_$DayCheckInOutModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
