// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complain_employee_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ComplainEmployeeListModel _$ComplainEmployeeListModelFromJson(
    Map<String, dynamic> json) {
  return _ComplainEmployeeListModel.fromJson(json);
}

/// @nodoc
mixin _$ComplainEmployeeListModel {
  @JsonKey(name: "cust_code")
  String get custCode => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "token")
  String get tokenId => throw _privateConstructorUsedError;
  @JsonKey(name: "mob_no")
  String get mobileNo => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ComplainEmployeeListModelCopyWith<ComplainEmployeeListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplainEmployeeListModelCopyWith<$Res> {
  factory $ComplainEmployeeListModelCopyWith(ComplainEmployeeListModel value,
          $Res Function(ComplainEmployeeListModel) then) =
      _$ComplainEmployeeListModelCopyWithImpl<$Res, ComplainEmployeeListModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "cust_code") String custCode,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "token") String tokenId,
      @JsonKey(name: "mob_no") String mobileNo});
}

/// @nodoc
class _$ComplainEmployeeListModelCopyWithImpl<$Res,
        $Val extends ComplainEmployeeListModel>
    implements $ComplainEmployeeListModelCopyWith<$Res> {
  _$ComplainEmployeeListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? custCode = null,
    Object? name = null,
    Object? tokenId = null,
    Object? mobileNo = null,
  }) {
    return _then(_value.copyWith(
      custCode: null == custCode
          ? _value.custCode
          : custCode // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      tokenId: null == tokenId
          ? _value.tokenId
          : tokenId // ignore: cast_nullable_to_non_nullable
              as String,
      mobileNo: null == mobileNo
          ? _value.mobileNo
          : mobileNo // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ComplainEmployeeListModelImplCopyWith<$Res>
    implements $ComplainEmployeeListModelCopyWith<$Res> {
  factory _$$ComplainEmployeeListModelImplCopyWith(
          _$ComplainEmployeeListModelImpl value,
          $Res Function(_$ComplainEmployeeListModelImpl) then) =
      __$$ComplainEmployeeListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "cust_code") String custCode,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "token") String tokenId,
      @JsonKey(name: "mob_no") String mobileNo});
}

/// @nodoc
class __$$ComplainEmployeeListModelImplCopyWithImpl<$Res>
    extends _$ComplainEmployeeListModelCopyWithImpl<$Res,
        _$ComplainEmployeeListModelImpl>
    implements _$$ComplainEmployeeListModelImplCopyWith<$Res> {
  __$$ComplainEmployeeListModelImplCopyWithImpl(
      _$ComplainEmployeeListModelImpl _value,
      $Res Function(_$ComplainEmployeeListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? custCode = null,
    Object? name = null,
    Object? tokenId = null,
    Object? mobileNo = null,
  }) {
    return _then(_$ComplainEmployeeListModelImpl(
      custCode: null == custCode
          ? _value.custCode
          : custCode // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      tokenId: null == tokenId
          ? _value.tokenId
          : tokenId // ignore: cast_nullable_to_non_nullable
              as String,
      mobileNo: null == mobileNo
          ? _value.mobileNo
          : mobileNo // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ComplainEmployeeListModelImpl implements _ComplainEmployeeListModel {
  const _$ComplainEmployeeListModelImpl(
      {@JsonKey(name: "cust_code") this.custCode = "",
      @JsonKey(name: "name") this.name = "",
      @JsonKey(name: "token") this.tokenId = "",
      @JsonKey(name: "mob_no") this.mobileNo = ""});

  factory _$ComplainEmployeeListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ComplainEmployeeListModelImplFromJson(json);

  @override
  @JsonKey(name: "cust_code")
  final String custCode;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "token")
  final String tokenId;
  @override
  @JsonKey(name: "mob_no")
  final String mobileNo;

  @override
  String toString() {
    return 'ComplainEmployeeListModel(custCode: $custCode, name: $name, tokenId: $tokenId, mobileNo: $mobileNo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComplainEmployeeListModelImpl &&
            (identical(other.custCode, custCode) ||
                other.custCode == custCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.tokenId, tokenId) || other.tokenId == tokenId) &&
            (identical(other.mobileNo, mobileNo) ||
                other.mobileNo == mobileNo));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, custCode, name, tokenId, mobileNo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ComplainEmployeeListModelImplCopyWith<_$ComplainEmployeeListModelImpl>
      get copyWith => __$$ComplainEmployeeListModelImplCopyWithImpl<
          _$ComplainEmployeeListModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ComplainEmployeeListModelImplToJson(
      this,
    );
  }
}

abstract class _ComplainEmployeeListModel implements ComplainEmployeeListModel {
  const factory _ComplainEmployeeListModel(
          {@JsonKey(name: "cust_code") final String custCode,
          @JsonKey(name: "name") final String name,
          @JsonKey(name: "token") final String tokenId,
          @JsonKey(name: "mob_no") final String mobileNo}) =
      _$ComplainEmployeeListModelImpl;

  factory _ComplainEmployeeListModel.fromJson(Map<String, dynamic> json) =
      _$ComplainEmployeeListModelImpl.fromJson;

  @override
  @JsonKey(name: "cust_code")
  String get custCode;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "token")
  String get tokenId;
  @override
  @JsonKey(name: "mob_no")
  String get mobileNo;
  @override
  @JsonKey(ignore: true)
  _$$ComplainEmployeeListModelImplCopyWith<_$ComplainEmployeeListModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
