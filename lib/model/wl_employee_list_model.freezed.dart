// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wl_employee_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WlEmployeeListModel _$WlEmployeeListModelFromJson(Map<String, dynamic> json) {
  return _WlEmployeeListModel.fromJson(json);
}

/// @nodoc
mixin _$WlEmployeeListModel {
  @JsonKey(name: "firm_shop")
  String get custCode => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_name")
  String get customerName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WlEmployeeListModelCopyWith<WlEmployeeListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WlEmployeeListModelCopyWith<$Res> {
  factory $WlEmployeeListModelCopyWith(
          WlEmployeeListModel value, $Res Function(WlEmployeeListModel) then) =
      _$WlEmployeeListModelCopyWithImpl<$Res, WlEmployeeListModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "firm_shop") String custCode,
      @JsonKey(name: "customer_name") String customerName});
}

/// @nodoc
class _$WlEmployeeListModelCopyWithImpl<$Res, $Val extends WlEmployeeListModel>
    implements $WlEmployeeListModelCopyWith<$Res> {
  _$WlEmployeeListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? custCode = null,
    Object? customerName = null,
  }) {
    return _then(_value.copyWith(
      custCode: null == custCode
          ? _value.custCode
          : custCode // ignore: cast_nullable_to_non_nullable
              as String,
      customerName: null == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WlEmployeeListModelImplCopyWith<$Res>
    implements $WlEmployeeListModelCopyWith<$Res> {
  factory _$$WlEmployeeListModelImplCopyWith(_$WlEmployeeListModelImpl value,
          $Res Function(_$WlEmployeeListModelImpl) then) =
      __$$WlEmployeeListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "firm_shop") String custCode,
      @JsonKey(name: "customer_name") String customerName});
}

/// @nodoc
class __$$WlEmployeeListModelImplCopyWithImpl<$Res>
    extends _$WlEmployeeListModelCopyWithImpl<$Res, _$WlEmployeeListModelImpl>
    implements _$$WlEmployeeListModelImplCopyWith<$Res> {
  __$$WlEmployeeListModelImplCopyWithImpl(_$WlEmployeeListModelImpl _value,
      $Res Function(_$WlEmployeeListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? custCode = null,
    Object? customerName = null,
  }) {
    return _then(_$WlEmployeeListModelImpl(
      custCode: null == custCode
          ? _value.custCode
          : custCode // ignore: cast_nullable_to_non_nullable
              as String,
      customerName: null == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WlEmployeeListModelImpl implements _WlEmployeeListModel {
  const _$WlEmployeeListModelImpl(
      {@JsonKey(name: "firm_shop") this.custCode = "",
      @JsonKey(name: "customer_name") this.customerName = ""});

  factory _$WlEmployeeListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WlEmployeeListModelImplFromJson(json);

  @override
  @JsonKey(name: "firm_shop")
  final String custCode;
  @override
  @JsonKey(name: "customer_name")
  final String customerName;

  @override
  String toString() {
    return 'WlEmployeeListModel(custCode: $custCode, customerName: $customerName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WlEmployeeListModelImpl &&
            (identical(other.custCode, custCode) ||
                other.custCode == custCode) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, custCode, customerName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WlEmployeeListModelImplCopyWith<_$WlEmployeeListModelImpl> get copyWith =>
      __$$WlEmployeeListModelImplCopyWithImpl<_$WlEmployeeListModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WlEmployeeListModelImplToJson(
      this,
    );
  }
}

abstract class _WlEmployeeListModel implements WlEmployeeListModel {
  const factory _WlEmployeeListModel(
          {@JsonKey(name: "firm_shop") final String custCode,
          @JsonKey(name: "customer_name") final String customerName}) =
      _$WlEmployeeListModelImpl;

  factory _WlEmployeeListModel.fromJson(Map<String, dynamic> json) =
      _$WlEmployeeListModelImpl.fromJson;

  @override
  @JsonKey(name: "firm_shop")
  String get custCode;
  @override
  @JsonKey(name: "customer_name")
  String get customerName;
  @override
  @JsonKey(ignore: true)
  _$$WlEmployeeListModelImplCopyWith<_$WlEmployeeListModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
