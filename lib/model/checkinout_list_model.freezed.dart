// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkinout_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CheckInOutListModel _$CheckInOutListModelFromJson(Map<String, dynamic> json) {
  return _CheckInOutListModel.fromJson(json);
}

/// @nodoc
mixin _$CheckInOutListModel {
  @JsonKey(name: "officepunch")
  String get officePunch => throw _privateConstructorUsedError;
  @JsonKey(name: "address")
  String get address => throw _privateConstructorUsedError;
  @JsonKey(name: "p_type")
  String get punchType => throw _privateConstructorUsedError;
  @JsonKey(name: "p_type_main")
  String get punchTypeMain => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CheckInOutListModelCopyWith<CheckInOutListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInOutListModelCopyWith<$Res> {
  factory $CheckInOutListModelCopyWith(
          CheckInOutListModel value, $Res Function(CheckInOutListModel) then) =
      _$CheckInOutListModelCopyWithImpl<$Res, CheckInOutListModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "officepunch") String officePunch,
      @JsonKey(name: "address") String address,
      @JsonKey(name: "p_type") String punchType,
      @JsonKey(name: "p_type_main") String punchTypeMain});
}

/// @nodoc
class _$CheckInOutListModelCopyWithImpl<$Res, $Val extends CheckInOutListModel>
    implements $CheckInOutListModelCopyWith<$Res> {
  _$CheckInOutListModelCopyWithImpl(this._value, this._then);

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
      punchTypeMain: null == punchTypeMain
          ? _value.punchTypeMain
          : punchTypeMain // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckInOutListModelImplCopyWith<$Res>
    implements $CheckInOutListModelCopyWith<$Res> {
  factory _$$CheckInOutListModelImplCopyWith(_$CheckInOutListModelImpl value,
          $Res Function(_$CheckInOutListModelImpl) then) =
      __$$CheckInOutListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "officepunch") String officePunch,
      @JsonKey(name: "address") String address,
      @JsonKey(name: "p_type") String punchType,
      @JsonKey(name: "p_type_main") String punchTypeMain});
}

/// @nodoc
class __$$CheckInOutListModelImplCopyWithImpl<$Res>
    extends _$CheckInOutListModelCopyWithImpl<$Res, _$CheckInOutListModelImpl>
    implements _$$CheckInOutListModelImplCopyWith<$Res> {
  __$$CheckInOutListModelImplCopyWithImpl(_$CheckInOutListModelImpl _value,
      $Res Function(_$CheckInOutListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? officePunch = null,
    Object? address = null,
    Object? punchType = null,
    Object? punchTypeMain = null,
  }) {
    return _then(_$CheckInOutListModelImpl(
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
      punchTypeMain: null == punchTypeMain
          ? _value.punchTypeMain
          : punchTypeMain // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckInOutListModelImpl implements _CheckInOutListModel {
  const _$CheckInOutListModelImpl(
      {@JsonKey(name: "officepunch") this.officePunch = "",
      @JsonKey(name: "address") this.address = "",
      @JsonKey(name: "p_type") this.punchType = "",
      @JsonKey(name: "p_type_main") this.punchTypeMain = ""});

  factory _$CheckInOutListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckInOutListModelImplFromJson(json);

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
  @JsonKey(name: "p_type_main")
  final String punchTypeMain;

  @override
  String toString() {
    return 'CheckInOutListModel(officePunch: $officePunch, address: $address, punchType: $punchType, punchTypeMain: $punchTypeMain)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckInOutListModelImpl &&
            (identical(other.officePunch, officePunch) ||
                other.officePunch == officePunch) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.punchType, punchType) ||
                other.punchType == punchType) &&
            (identical(other.punchTypeMain, punchTypeMain) ||
                other.punchTypeMain == punchTypeMain));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, officePunch, address, punchType, punchTypeMain);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckInOutListModelImplCopyWith<_$CheckInOutListModelImpl> get copyWith =>
      __$$CheckInOutListModelImplCopyWithImpl<_$CheckInOutListModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckInOutListModelImplToJson(
      this,
    );
  }
}

abstract class _CheckInOutListModel implements CheckInOutListModel {
  const factory _CheckInOutListModel(
          {@JsonKey(name: "officepunch") final String officePunch,
          @JsonKey(name: "address") final String address,
          @JsonKey(name: "p_type") final String punchType,
          @JsonKey(name: "p_type_main") final String punchTypeMain}) =
      _$CheckInOutListModelImpl;

  factory _CheckInOutListModel.fromJson(Map<String, dynamic> json) =
      _$CheckInOutListModelImpl.fromJson;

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
  @JsonKey(name: "p_type_main")
  String get punchTypeMain;
  @override
  @JsonKey(ignore: true)
  _$$CheckInOutListModelImplCopyWith<_$CheckInOutListModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
