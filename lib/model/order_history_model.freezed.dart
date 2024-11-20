// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OrderHistoryModel _$OrderHistoryModelFromJson(Map<String, dynamic> json) {
  return _OrderHistoryModel.fromJson(json);
}

/// @nodoc
mixin _$OrderHistoryModel {
  @JsonKey(name: "order_no")
  String get orderNo => throw _privateConstructorUsedError;
  @JsonKey(name: "order_date")
  String get orderDate => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_code")
  String get custCode => throw _privateConstructorUsedError;
  @JsonKey(name: "totalAmount")
  String get totalAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_name")
  String get custName => throw _privateConstructorUsedError;
  @JsonKey(name: "order_status")
  String get orderStatus => throw _privateConstructorUsedError;
  @JsonKey(name: "schemeflag")
  String get schemeflag => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderHistoryModelCopyWith<OrderHistoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderHistoryModelCopyWith<$Res> {
  factory $OrderHistoryModelCopyWith(
          OrderHistoryModel value, $Res Function(OrderHistoryModel) then) =
      _$OrderHistoryModelCopyWithImpl<$Res, OrderHistoryModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "order_no") String orderNo,
      @JsonKey(name: "order_date") String orderDate,
      @JsonKey(name: "customer_code") String custCode,
      @JsonKey(name: "totalAmount") String totalAmount,
      @JsonKey(name: "customer_name") String custName,
      @JsonKey(name: "order_status") String orderStatus,
      @JsonKey(name: "schemeflag") String schemeflag});
}

/// @nodoc
class _$OrderHistoryModelCopyWithImpl<$Res, $Val extends OrderHistoryModel>
    implements $OrderHistoryModelCopyWith<$Res> {
  _$OrderHistoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderNo = null,
    Object? orderDate = null,
    Object? custCode = null,
    Object? totalAmount = null,
    Object? custName = null,
    Object? orderStatus = null,
    Object? schemeflag = null,
  }) {
    return _then(_value.copyWith(
      orderNo: null == orderNo
          ? _value.orderNo
          : orderNo // ignore: cast_nullable_to_non_nullable
              as String,
      orderDate: null == orderDate
          ? _value.orderDate
          : orderDate // ignore: cast_nullable_to_non_nullable
              as String,
      custCode: null == custCode
          ? _value.custCode
          : custCode // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as String,
      custName: null == custName
          ? _value.custName
          : custName // ignore: cast_nullable_to_non_nullable
              as String,
      orderStatus: null == orderStatus
          ? _value.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String,
      schemeflag: null == schemeflag
          ? _value.schemeflag
          : schemeflag // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderHistoryModelImplCopyWith<$Res>
    implements $OrderHistoryModelCopyWith<$Res> {
  factory _$$OrderHistoryModelImplCopyWith(_$OrderHistoryModelImpl value,
          $Res Function(_$OrderHistoryModelImpl) then) =
      __$$OrderHistoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "order_no") String orderNo,
      @JsonKey(name: "order_date") String orderDate,
      @JsonKey(name: "customer_code") String custCode,
      @JsonKey(name: "totalAmount") String totalAmount,
      @JsonKey(name: "customer_name") String custName,
      @JsonKey(name: "order_status") String orderStatus,
      @JsonKey(name: "schemeflag") String schemeflag});
}

/// @nodoc
class __$$OrderHistoryModelImplCopyWithImpl<$Res>
    extends _$OrderHistoryModelCopyWithImpl<$Res, _$OrderHistoryModelImpl>
    implements _$$OrderHistoryModelImplCopyWith<$Res> {
  __$$OrderHistoryModelImplCopyWithImpl(_$OrderHistoryModelImpl _value,
      $Res Function(_$OrderHistoryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderNo = null,
    Object? orderDate = null,
    Object? custCode = null,
    Object? totalAmount = null,
    Object? custName = null,
    Object? orderStatus = null,
    Object? schemeflag = null,
  }) {
    return _then(_$OrderHistoryModelImpl(
      orderNo: null == orderNo
          ? _value.orderNo
          : orderNo // ignore: cast_nullable_to_non_nullable
              as String,
      orderDate: null == orderDate
          ? _value.orderDate
          : orderDate // ignore: cast_nullable_to_non_nullable
              as String,
      custCode: null == custCode
          ? _value.custCode
          : custCode // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as String,
      custName: null == custName
          ? _value.custName
          : custName // ignore: cast_nullable_to_non_nullable
              as String,
      orderStatus: null == orderStatus
          ? _value.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String,
      schemeflag: null == schemeflag
          ? _value.schemeflag
          : schemeflag // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderHistoryModelImpl implements _OrderHistoryModel {
  const _$OrderHistoryModelImpl(
      {@JsonKey(name: "order_no") this.orderNo = "",
      @JsonKey(name: "order_date") this.orderDate = "",
      @JsonKey(name: "customer_code") this.custCode = "",
      @JsonKey(name: "totalAmount") this.totalAmount = "",
      @JsonKey(name: "customer_name") this.custName = "",
      @JsonKey(name: "order_status") this.orderStatus = "",
      @JsonKey(name: "schemeflag") this.schemeflag = ""});

  factory _$OrderHistoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderHistoryModelImplFromJson(json);

  @override
  @JsonKey(name: "order_no")
  final String orderNo;
  @override
  @JsonKey(name: "order_date")
  final String orderDate;
  @override
  @JsonKey(name: "customer_code")
  final String custCode;
  @override
  @JsonKey(name: "totalAmount")
  final String totalAmount;
  @override
  @JsonKey(name: "customer_name")
  final String custName;
  @override
  @JsonKey(name: "order_status")
  final String orderStatus;
  @override
  @JsonKey(name: "schemeflag")
  final String schemeflag;

  @override
  String toString() {
    return 'OrderHistoryModel(orderNo: $orderNo, orderDate: $orderDate, custCode: $custCode, totalAmount: $totalAmount, custName: $custName, orderStatus: $orderStatus, schemeflag: $schemeflag)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderHistoryModelImpl &&
            (identical(other.orderNo, orderNo) || other.orderNo == orderNo) &&
            (identical(other.orderDate, orderDate) ||
                other.orderDate == orderDate) &&
            (identical(other.custCode, custCode) ||
                other.custCode == custCode) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.custName, custName) ||
                other.custName == custName) &&
            (identical(other.orderStatus, orderStatus) ||
                other.orderStatus == orderStatus) &&
            (identical(other.schemeflag, schemeflag) ||
                other.schemeflag == schemeflag));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, orderNo, orderDate, custCode,
      totalAmount, custName, orderStatus, schemeflag);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderHistoryModelImplCopyWith<_$OrderHistoryModelImpl> get copyWith =>
      __$$OrderHistoryModelImplCopyWithImpl<_$OrderHistoryModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderHistoryModelImplToJson(
      this,
    );
  }
}

abstract class _OrderHistoryModel implements OrderHistoryModel {
  const factory _OrderHistoryModel(
          {@JsonKey(name: "order_no") final String orderNo,
          @JsonKey(name: "order_date") final String orderDate,
          @JsonKey(name: "customer_code") final String custCode,
          @JsonKey(name: "totalAmount") final String totalAmount,
          @JsonKey(name: "customer_name") final String custName,
          @JsonKey(name: "order_status") final String orderStatus,
          @JsonKey(name: "schemeflag") final String schemeflag}) =
      _$OrderHistoryModelImpl;

  factory _OrderHistoryModel.fromJson(Map<String, dynamic> json) =
      _$OrderHistoryModelImpl.fromJson;

  @override
  @JsonKey(name: "order_no")
  String get orderNo;
  @override
  @JsonKey(name: "order_date")
  String get orderDate;
  @override
  @JsonKey(name: "customer_code")
  String get custCode;
  @override
  @JsonKey(name: "totalAmount")
  String get totalAmount;
  @override
  @JsonKey(name: "customer_name")
  String get custName;
  @override
  @JsonKey(name: "order_status")
  String get orderStatus;
  @override
  @JsonKey(name: "schemeflag")
  String get schemeflag;
  @override
  @JsonKey(ignore: true)
  _$$OrderHistoryModelImplCopyWith<_$OrderHistoryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
