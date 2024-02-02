// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

LocationDetailsModel _$LocationDetailsModelFromJson(Map<String, dynamic> json) {
  return _LocationDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$LocationDetailsModel {
  @JsonKey(name: "officepunch")
  String get officePunch => throw _privateConstructorUsedError;
  @JsonKey(name: "address")
  String get address => throw _privateConstructorUsedError;
  @JsonKey(name: "p_type")
  String get punchType => throw _privateConstructorUsedError;
  @JsonKey(name: "dateFormatted")
  String get date => throw _privateConstructorUsedError;
  @JsonKey(name: "timeFormatted")
  String get time => throw _privateConstructorUsedError;
  @JsonKey(name: "p_type_main")
  String get punchTypeMain => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LocationDetailsModelCopyWith<LocationDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationDetailsModelCopyWith<$Res> {
  factory $LocationDetailsModelCopyWith(LocationDetailsModel value,
          $Res Function(LocationDetailsModel) then) =
      _$LocationDetailsModelCopyWithImpl<$Res, LocationDetailsModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "officepunch") String officePunch,
      @JsonKey(name: "address") String address,
      @JsonKey(name: "p_type") String punchType,
      @JsonKey(name: "dateFormatted") String date,
      @JsonKey(name: "timeFormatted") String time,
      @JsonKey(name: "p_type_main") String punchTypeMain});
}

/// @nodoc
class _$LocationDetailsModelCopyWithImpl<$Res,
        $Val extends LocationDetailsModel>
    implements $LocationDetailsModelCopyWith<$Res> {
  _$LocationDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? officePunch = null,
    Object? address = null,
    Object? punchType = null,
    Object? date = null,
    Object? time = null,
    Object? punchTypeMain = null,
  }) {
    return _then(_value.copyWith(
      officePunch: null == officePunch
          ? _value.officePunch
          : officePunch // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      punchType: null == punchType
          ? _value.punchType
          : punchType // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      punchTypeMain: null == punchTypeMain
          ? _value.punchTypeMain
          : punchTypeMain // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationDetailsModelImplCopyWith<$Res>
    implements $LocationDetailsModelCopyWith<$Res> {
  factory _$$LocationDetailsModelImplCopyWith(_$LocationDetailsModelImpl value,
          $Res Function(_$LocationDetailsModelImpl) then) =
      __$$LocationDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "officepunch") String officePunch,
      @JsonKey(name: "address") String address,
      @JsonKey(name: "p_type") String punchType,
      @JsonKey(name: "dateFormatted") String date,
      @JsonKey(name: "timeFormatted") String time,
      @JsonKey(name: "p_type_main") String punchTypeMain});
}

/// @nodoc
class __$$LocationDetailsModelImplCopyWithImpl<$Res>
    extends _$LocationDetailsModelCopyWithImpl<$Res, _$LocationDetailsModelImpl>
    implements _$$LocationDetailsModelImplCopyWith<$Res> {
  __$$LocationDetailsModelImplCopyWithImpl(_$LocationDetailsModelImpl _value,
      $Res Function(_$LocationDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? officePunch = null,
    Object? address = null,
    Object? punchType = null,
    Object? date = null,
    Object? time = null,
    Object? punchTypeMain = null,
  }) {
    return _then(_$LocationDetailsModelImpl(
      officePunch: null == officePunch
          ? _value.officePunch
          : officePunch // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      punchType: null == punchType
          ? _value.punchType
          : punchType // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      punchTypeMain: null == punchTypeMain
          ? _value.punchTypeMain
          : punchTypeMain // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationDetailsModelImpl implements _LocationDetailsModel {
  const _$LocationDetailsModelImpl(
      {@JsonKey(name: "officepunch") this.officePunch = "",
      @JsonKey(name: "address") this.address = "",
      @JsonKey(name: "p_type") this.punchType = "",
      @JsonKey(name: "dateFormatted") this.date = "",
      @JsonKey(name: "timeFormatted") this.time = "",
      @JsonKey(name: "p_type_main") this.punchTypeMain = ""});

  factory _$LocationDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationDetailsModelImplFromJson(json);

  @override
  @JsonKey(name: "officepunch")
  final String officePunch;
  @override
  @JsonKey(name: "address")
  final String address;
  @override
  @JsonKey(name: "p_type")
  final String punchType;
  @override
  @JsonKey(name: "dateFormatted")
  final String date;
  @override
  @JsonKey(name: "timeFormatted")
  final String time;
  @override
  @JsonKey(name: "p_type_main")
  final String punchTypeMain;

  @override
  String toString() {
    return 'LocationDetailsModel(officePunch: $officePunch, address: $address, punchType: $punchType, date: $date, time: $time, punchTypeMain: $punchTypeMain)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationDetailsModelImpl &&
            (identical(other.officePunch, officePunch) ||
                other.officePunch == officePunch) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.punchType, punchType) ||
                other.punchType == punchType) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.punchTypeMain, punchTypeMain) ||
                other.punchTypeMain == punchTypeMain));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, officePunch, address, punchType, date, time, punchTypeMain);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationDetailsModelImplCopyWith<_$LocationDetailsModelImpl>
      get copyWith =>
          __$$LocationDetailsModelImplCopyWithImpl<_$LocationDetailsModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _LocationDetailsModel implements LocationDetailsModel {
  const factory _LocationDetailsModel(
          {@JsonKey(name: "officepunch") final String officePunch,
          @JsonKey(name: "address") final String address,
          @JsonKey(name: "p_type") final String punchType,
          @JsonKey(name: "dateFormatted") final String date,
          @JsonKey(name: "timeFormatted") final String time,
          @JsonKey(name: "p_type_main") final String punchTypeMain}) =
      _$LocationDetailsModelImpl;

  factory _LocationDetailsModel.fromJson(Map<String, dynamic> json) =
      _$LocationDetailsModelImpl.fromJson;

  @override
  @JsonKey(name: "officepunch")
  String get officePunch;
  @override
  @JsonKey(name: "address")
  String get address;
  @override
  @JsonKey(name: "p_type")
  String get punchType;
  @override
  @JsonKey(name: "dateFormatted")
  String get date;
  @override
  @JsonKey(name: "timeFormatted")
  String get time;
  @override
  @JsonKey(name: "p_type_main")
  String get punchTypeMain;
  @override
  @JsonKey(ignore: true)
  _$$LocationDetailsModelImplCopyWith<_$LocationDetailsModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
