// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) {
  return _ProfileModel.fromJson(json);
}

/// @nodoc
mixin _$ProfileModel {
  String get user_name => throw _privateConstructorUsedError;
  String get email_id => throw _privateConstructorUsedError;
  String get mob_no => throw _privateConstructorUsedError;
  String get img => throw _privateConstructorUsedError;
  String get user_type => throw _privateConstructorUsedError;
  String get designation => throw _privateConstructorUsedError;
  String get reportmane_empid => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileModelCopyWith<ProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileModelCopyWith<$Res> {
  factory $ProfileModelCopyWith(
          ProfileModel value, $Res Function(ProfileModel) then) =
      _$ProfileModelCopyWithImpl<$Res, ProfileModel>;
  @useResult
  $Res call(
      {String user_name,
      String email_id,
      String mob_no,
      String img,
      String user_type,
      String designation,
      String reportmane_empid,
      String address});
}

/// @nodoc
class _$ProfileModelCopyWithImpl<$Res, $Val extends ProfileModel>
    implements $ProfileModelCopyWith<$Res> {
  _$ProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_name = null,
    Object? email_id = null,
    Object? mob_no = null,
    Object? img = null,
    Object? user_type = null,
    Object? designation = null,
    Object? reportmane_empid = null,
    Object? address = null,
  }) {
    return _then(_value.copyWith(
      user_name: null == user_name
          ? _value.user_name
          : user_name // ignore: cast_nullable_to_non_nullable
              as String,
      email_id: null == email_id
          ? _value.email_id
          : email_id // ignore: cast_nullable_to_non_nullable
              as String,
      mob_no: null == mob_no
          ? _value.mob_no
          : mob_no // ignore: cast_nullable_to_non_nullable
              as String,
      img: null == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String,
      user_type: null == user_type
          ? _value.user_type
          : user_type // ignore: cast_nullable_to_non_nullable
              as String,
      designation: null == designation
          ? _value.designation
          : designation // ignore: cast_nullable_to_non_nullable
              as String,
      reportmane_empid: null == reportmane_empid
          ? _value.reportmane_empid
          : reportmane_empid // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileModelImplCopyWith<$Res>
    implements $ProfileModelCopyWith<$Res> {
  factory _$$ProfileModelImplCopyWith(
          _$ProfileModelImpl value, $Res Function(_$ProfileModelImpl) then) =
      __$$ProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String user_name,
      String email_id,
      String mob_no,
      String img,
      String user_type,
      String designation,
      String reportmane_empid,
      String address});
}

/// @nodoc
class __$$ProfileModelImplCopyWithImpl<$Res>
    extends _$ProfileModelCopyWithImpl<$Res, _$ProfileModelImpl>
    implements _$$ProfileModelImplCopyWith<$Res> {
  __$$ProfileModelImplCopyWithImpl(
      _$ProfileModelImpl _value, $Res Function(_$ProfileModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_name = null,
    Object? email_id = null,
    Object? mob_no = null,
    Object? img = null,
    Object? user_type = null,
    Object? designation = null,
    Object? reportmane_empid = null,
    Object? address = null,
  }) {
    return _then(_$ProfileModelImpl(
      user_name: null == user_name
          ? _value.user_name
          : user_name // ignore: cast_nullable_to_non_nullable
              as String,
      email_id: null == email_id
          ? _value.email_id
          : email_id // ignore: cast_nullable_to_non_nullable
              as String,
      mob_no: null == mob_no
          ? _value.mob_no
          : mob_no // ignore: cast_nullable_to_non_nullable
              as String,
      img: null == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String,
      user_type: null == user_type
          ? _value.user_type
          : user_type // ignore: cast_nullable_to_non_nullable
              as String,
      designation: null == designation
          ? _value.designation
          : designation // ignore: cast_nullable_to_non_nullable
              as String,
      reportmane_empid: null == reportmane_empid
          ? _value.reportmane_empid
          : reportmane_empid // ignore: cast_nullable_to_non_nullable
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
class _$ProfileModelImpl implements _ProfileModel {
  const _$ProfileModelImpl(
      {this.user_name = "",
      this.email_id = "",
      this.mob_no = "",
      this.img = "",
      this.user_type = "",
      this.designation = "",
      this.reportmane_empid = "",
      this.address = ""});

  factory _$ProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileModelImplFromJson(json);

  @override
  @JsonKey()
  final String user_name;
  @override
  @JsonKey()
  final String email_id;
  @override
  @JsonKey()
  final String mob_no;
  @override
  @JsonKey()
  final String img;
  @override
  @JsonKey()
  final String user_type;
  @override
  @JsonKey()
  final String designation;
  @override
  @JsonKey()
  final String reportmane_empid;
  @override
  @JsonKey()
  final String address;

  @override
  String toString() {
    return 'ProfileModel(user_name: $user_name, email_id: $email_id, mob_no: $mob_no, img: $img, user_type: $user_type, designation: $designation, reportmane_empid: $reportmane_empid, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileModelImpl &&
            (identical(other.user_name, user_name) ||
                other.user_name == user_name) &&
            (identical(other.email_id, email_id) ||
                other.email_id == email_id) &&
            (identical(other.mob_no, mob_no) || other.mob_no == mob_no) &&
            (identical(other.img, img) || other.img == img) &&
            (identical(other.user_type, user_type) ||
                other.user_type == user_type) &&
            (identical(other.designation, designation) ||
                other.designation == designation) &&
            (identical(other.reportmane_empid, reportmane_empid) ||
                other.reportmane_empid == reportmane_empid) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, user_name, email_id, mob_no, img,
      user_type, designation, reportmane_empid, address);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileModelImplCopyWith<_$ProfileModelImpl> get copyWith =>
      __$$ProfileModelImplCopyWithImpl<_$ProfileModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileModelImplToJson(
      this,
    );
  }
}

abstract class _ProfileModel implements ProfileModel {
  const factory _ProfileModel(
      {final String user_name,
      final String email_id,
      final String mob_no,
      final String img,
      final String user_type,
      final String designation,
      final String reportmane_empid,
      final String address}) = _$ProfileModelImpl;

  factory _ProfileModel.fromJson(Map<String, dynamic> json) =
      _$ProfileModelImpl.fromJson;

  @override
  String get user_name;
  @override
  String get email_id;
  @override
  String get mob_no;
  @override
  String get img;
  @override
  String get user_type;
  @override
  String get designation;
  @override
  String get reportmane_empid;
  @override
  String get address;
  @override
  @JsonKey(ignore: true)
  _$$ProfileModelImplCopyWith<_$ProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
