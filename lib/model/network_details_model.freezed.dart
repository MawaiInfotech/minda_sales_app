// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NetworkDetailsModel _$NetworkDetailsModelFromJson(Map<String, dynamic> json) {
  return _NetworkDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$NetworkDetailsModel {
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "firm")
  String get firm => throw _privateConstructorUsedError;
  @JsonKey(name: "mob_no")
  String get mobNo => throw _privateConstructorUsedError;
  @JsonKey(name: "sub_type")
  String get subType => throw _privateConstructorUsedError;
  @JsonKey(name: "address")
  String get address => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NetworkDetailsModelCopyWith<NetworkDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkDetailsModelCopyWith<$Res> {
  factory $NetworkDetailsModelCopyWith(
          NetworkDetailsModel value, $Res Function(NetworkDetailsModel) then) =
      _$NetworkDetailsModelCopyWithImpl<$Res, NetworkDetailsModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "name") String name,
      @JsonKey(name: "firm") String firm,
      @JsonKey(name: "mob_no") String mobNo,
      @JsonKey(name: "sub_type") String subType,
      @JsonKey(name: "address") String address});
}

/// @nodoc
class _$NetworkDetailsModelCopyWithImpl<$Res, $Val extends NetworkDetailsModel>
    implements $NetworkDetailsModelCopyWith<$Res> {
  _$NetworkDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? firm = null,
    Object? mobNo = null,
    Object? subType = null,
    Object? address = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      firm: null == firm
          ? _value.firm
          : firm // ignore: cast_nullable_to_non_nullable
              as String,
      mobNo: null == mobNo
          ? _value.mobNo
          : mobNo // ignore: cast_nullable_to_non_nullable
              as String,
      subType: null == subType
          ? _value.subType
          : subType // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NetworkDetailsModelImplCopyWith<$Res>
    implements $NetworkDetailsModelCopyWith<$Res> {
  factory _$$NetworkDetailsModelImplCopyWith(_$NetworkDetailsModelImpl value,
          $Res Function(_$NetworkDetailsModelImpl) then) =
      __$$NetworkDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "name") String name,
      @JsonKey(name: "firm") String firm,
      @JsonKey(name: "mob_no") String mobNo,
      @JsonKey(name: "sub_type") String subType,
      @JsonKey(name: "address") String address});
}

/// @nodoc
class __$$NetworkDetailsModelImplCopyWithImpl<$Res>
    extends _$NetworkDetailsModelCopyWithImpl<$Res, _$NetworkDetailsModelImpl>
    implements _$$NetworkDetailsModelImplCopyWith<$Res> {
  __$$NetworkDetailsModelImplCopyWithImpl(_$NetworkDetailsModelImpl _value,
      $Res Function(_$NetworkDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? firm = null,
    Object? mobNo = null,
    Object? subType = null,
    Object? address = null,
  }) {
    return _then(_$NetworkDetailsModelImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      firm: null == firm
          ? _value.firm
          : firm // ignore: cast_nullable_to_non_nullable
              as String,
      mobNo: null == mobNo
          ? _value.mobNo
          : mobNo // ignore: cast_nullable_to_non_nullable
              as String,
      subType: null == subType
          ? _value.subType
          : subType // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NetworkDetailsModelImpl implements _NetworkDetailsModel {
  const _$NetworkDetailsModelImpl(
      {@JsonKey(name: "name") this.name = "",
      @JsonKey(name: "firm") this.firm = "",
      @JsonKey(name: "mob_no") this.mobNo = "",
      @JsonKey(name: "sub_type") this.subType = "",
      @JsonKey(name: "address") this.address = ""});

  factory _$NetworkDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetworkDetailsModelImplFromJson(json);

  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "firm")
  final String firm;
  @override
  @JsonKey(name: "mob_no")
  final String mobNo;
  @override
  @JsonKey(name: "sub_type")
  final String subType;
  @override
  @JsonKey(name: "address")
  final String address;

  @override
  String toString() {
    return 'NetworkDetailsModel(name: $name, firm: $firm, mobNo: $mobNo, subType: $subType, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkDetailsModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.firm, firm) || other.firm == firm) &&
            (identical(other.mobNo, mobNo) || other.mobNo == mobNo) &&
            (identical(other.subType, subType) || other.subType == subType) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, firm, mobNo, subType, address);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkDetailsModelImplCopyWith<_$NetworkDetailsModelImpl> get copyWith =>
      __$$NetworkDetailsModelImplCopyWithImpl<_$NetworkDetailsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NetworkDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _NetworkDetailsModel implements NetworkDetailsModel {
  const factory _NetworkDetailsModel(
          {@JsonKey(name: "name") final String name,
          @JsonKey(name: "firm") final String firm,
          @JsonKey(name: "mob_no") final String mobNo,
          @JsonKey(name: "sub_type") final String subType,
          @JsonKey(name: "address") final String address}) =
      _$NetworkDetailsModelImpl;

  factory _NetworkDetailsModel.fromJson(Map<String, dynamic> json) =
      _$NetworkDetailsModelImpl.fromJson;

  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "firm")
  String get firm;
  @override
  @JsonKey(name: "mob_no")
  String get mobNo;
  @override
  @JsonKey(name: "sub_type")
  String get subType;
  @override
  @JsonKey(name: "address")
  String get address;
  @override
  @JsonKey(ignore: true)
  _$$NetworkDetailsModelImplCopyWith<_$NetworkDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
