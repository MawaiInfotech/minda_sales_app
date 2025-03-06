// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EmployeeListModel _$EmployeeListModelFromJson(Map<String, dynamic> json) {
  return _EmployeeListModel.fromJson(json);
}

/// @nodoc
mixin _$EmployeeListModel {
  @JsonKey(name: "cust_code")
  String get custCode => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "mob_no")
  String get mobileNo => throw _privateConstructorUsedError;
  @JsonKey(name: "firm")
  String get firmName => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_name")
  String get custName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeeListModelCopyWith<EmployeeListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeListModelCopyWith<$Res> {
  factory $EmployeeListModelCopyWith(
          EmployeeListModel value, $Res Function(EmployeeListModel) then) =
      _$EmployeeListModelCopyWithImpl<$Res, EmployeeListModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "cust_code") String custCode,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "mob_no") String mobileNo,
      @JsonKey(name: "firm") String firmName,
      @JsonKey(name: "customer_name") String custName});
}

/// @nodoc
class _$EmployeeListModelCopyWithImpl<$Res, $Val extends EmployeeListModel>
    implements $EmployeeListModelCopyWith<$Res> {
  _$EmployeeListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? custCode = null,
    Object? name = null,
    Object? mobileNo = null,
    Object? firmName = null,
    Object? custName = null,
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
      mobileNo: null == mobileNo
          ? _value.mobileNo
          : mobileNo // ignore: cast_nullable_to_non_nullable
              as String,
      firmName: null == firmName
          ? _value.firmName
          : firmName // ignore: cast_nullable_to_non_nullable
              as String,
      custName: null == custName
          ? _value.custName
          : custName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EmployeeListModelImplCopyWith<$Res>
    implements $EmployeeListModelCopyWith<$Res> {
  factory _$$EmployeeListModelImplCopyWith(_$EmployeeListModelImpl value,
          $Res Function(_$EmployeeListModelImpl) then) =
      __$$EmployeeListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "cust_code") String custCode,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "mob_no") String mobileNo,
      @JsonKey(name: "firm") String firmName,
      @JsonKey(name: "customer_name") String custName});
}

/// @nodoc
class __$$EmployeeListModelImplCopyWithImpl<$Res>
    extends _$EmployeeListModelCopyWithImpl<$Res, _$EmployeeListModelImpl>
    implements _$$EmployeeListModelImplCopyWith<$Res> {
  __$$EmployeeListModelImplCopyWithImpl(_$EmployeeListModelImpl _value,
      $Res Function(_$EmployeeListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? custCode = null,
    Object? name = null,
    Object? mobileNo = null,
    Object? firmName = null,
    Object? custName = null,
  }) {
    return _then(_$EmployeeListModelImpl(
      custCode: null == custCode
          ? _value.custCode
          : custCode // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      mobileNo: null == mobileNo
          ? _value.mobileNo
          : mobileNo // ignore: cast_nullable_to_non_nullable
              as String,
      firmName: null == firmName
          ? _value.firmName
          : firmName // ignore: cast_nullable_to_non_nullable
              as String,
      custName: null == custName
          ? _value.custName
          : custName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeeListModelImpl implements _EmployeeListModel {
  const _$EmployeeListModelImpl(
      {@JsonKey(name: "cust_code") this.custCode = "",
      @JsonKey(name: "name") this.name = "",
      @JsonKey(name: "mob_no") this.mobileNo = "",
      @JsonKey(name: "firm") this.firmName = "",
      @JsonKey(name: "customer_name") this.custName = ""});

  factory _$EmployeeListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeeListModelImplFromJson(json);

  @override
  @JsonKey(name: "cust_code")
  final String custCode;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "mob_no")
  final String mobileNo;
  @override
  @JsonKey(name: "firm")
  final String firmName;
  @override
  @JsonKey(name: "customer_name")
  final String custName;

  @override
  String toString() {
    return 'EmployeeListModel(custCode: $custCode, name: $name, mobileNo: $mobileNo, firmName: $firmName, custName: $custName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeListModelImpl &&
            (identical(other.custCode, custCode) ||
                other.custCode == custCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.mobileNo, mobileNo) ||
                other.mobileNo == mobileNo) &&
            (identical(other.firmName, firmName) ||
                other.firmName == firmName) &&
            (identical(other.custName, custName) ||
                other.custName == custName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, custCode, name, mobileNo, firmName, custName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeListModelImplCopyWith<_$EmployeeListModelImpl> get copyWith =>
      __$$EmployeeListModelImplCopyWithImpl<_$EmployeeListModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeListModelImplToJson(
      this,
    );
  }
}

abstract class _EmployeeListModel implements EmployeeListModel {
  const factory _EmployeeListModel(
          {@JsonKey(name: "cust_code") final String custCode,
          @JsonKey(name: "name") final String name,
          @JsonKey(name: "mob_no") final String mobileNo,
          @JsonKey(name: "firm") final String firmName,
          @JsonKey(name: "customer_name") final String custName}) =
      _$EmployeeListModelImpl;

  factory _EmployeeListModel.fromJson(Map<String, dynamic> json) =
      _$EmployeeListModelImpl.fromJson;

  @override
  @JsonKey(name: "cust_code")
  String get custCode;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "mob_no")
  String get mobileNo;
  @override
  @JsonKey(name: "firm")
  String get firmName;
  @override
  @JsonKey(name: "customer_name")
  String get custName;
  @override
  @JsonKey(ignore: true)
  _$$EmployeeListModelImplCopyWith<_$EmployeeListModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
