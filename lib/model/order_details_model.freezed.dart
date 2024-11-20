// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OrderDetailsModel _$OrderDetailsModelFromJson(Map<String, dynamic> json) {
  return _OrderDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$OrderDetailsModel {
  @JsonKey(name: "order_no")
  String get orderNo => throw _privateConstructorUsedError;
  @JsonKey(name: "order_date")
  String get orderDate => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_code")
  String get custCode => throw _privateConstructorUsedError;
  @JsonKey(name: "bill_addr")
  String get billingAddress => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "order_status")
  String get orderStatus => throw _privateConstructorUsedError;
  @JsonKey(name: "totalAmount")
  double get totalAmount => throw _privateConstructorUsedError;
  List<OrderDetailsListModel> get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderDetailsModelCopyWith<OrderDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderDetailsModelCopyWith<$Res> {
  factory $OrderDetailsModelCopyWith(
          OrderDetailsModel value, $Res Function(OrderDetailsModel) then) =
      _$OrderDetailsModelCopyWithImpl<$Res, OrderDetailsModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "order_no") String orderNo,
      @JsonKey(name: "order_date") String orderDate,
      @JsonKey(name: "customer_code") String custCode,
      @JsonKey(name: "bill_addr") String billingAddress,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "order_status") String orderStatus,
      @JsonKey(name: "totalAmount") double totalAmount,
      List<OrderDetailsListModel> data});
}

/// @nodoc
class _$OrderDetailsModelCopyWithImpl<$Res, $Val extends OrderDetailsModel>
    implements $OrderDetailsModelCopyWith<$Res> {
  _$OrderDetailsModelCopyWithImpl(this._value, this._then);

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
    Object? billingAddress = null,
    Object? name = null,
    Object? orderStatus = null,
    Object? totalAmount = null,
    Object? data = null,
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
      billingAddress: null == billingAddress
          ? _value.billingAddress
          : billingAddress // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      orderStatus: null == orderStatus
          ? _value.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<OrderDetailsListModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderDetailsModelImplCopyWith<$Res>
    implements $OrderDetailsModelCopyWith<$Res> {
  factory _$$OrderDetailsModelImplCopyWith(_$OrderDetailsModelImpl value,
          $Res Function(_$OrderDetailsModelImpl) then) =
      __$$OrderDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "order_no") String orderNo,
      @JsonKey(name: "order_date") String orderDate,
      @JsonKey(name: "customer_code") String custCode,
      @JsonKey(name: "bill_addr") String billingAddress,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "order_status") String orderStatus,
      @JsonKey(name: "totalAmount") double totalAmount,
      List<OrderDetailsListModel> data});
}

/// @nodoc
class __$$OrderDetailsModelImplCopyWithImpl<$Res>
    extends _$OrderDetailsModelCopyWithImpl<$Res, _$OrderDetailsModelImpl>
    implements _$$OrderDetailsModelImplCopyWith<$Res> {
  __$$OrderDetailsModelImplCopyWithImpl(_$OrderDetailsModelImpl _value,
      $Res Function(_$OrderDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderNo = null,
    Object? orderDate = null,
    Object? custCode = null,
    Object? billingAddress = null,
    Object? name = null,
    Object? orderStatus = null,
    Object? totalAmount = null,
    Object? data = null,
  }) {
    return _then(_$OrderDetailsModelImpl(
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
      billingAddress: null == billingAddress
          ? _value.billingAddress
          : billingAddress // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      orderStatus: null == orderStatus
          ? _value.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<OrderDetailsListModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderDetailsModelImpl implements _OrderDetailsModel {
  const _$OrderDetailsModelImpl(
      {@JsonKey(name: "order_no") this.orderNo = "",
      @JsonKey(name: "order_date") this.orderDate = "",
      @JsonKey(name: "customer_code") this.custCode = "",
      @JsonKey(name: "bill_addr") this.billingAddress = "",
      @JsonKey(name: "name") this.name = "",
      @JsonKey(name: "order_status") this.orderStatus = "",
      @JsonKey(name: "totalAmount") this.totalAmount = 0.0,
      final List<OrderDetailsListModel> data = const <OrderDetailsListModel>[]})
      : _data = data;

  factory _$OrderDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderDetailsModelImplFromJson(json);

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
  @JsonKey(name: "bill_addr")
  final String billingAddress;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "order_status")
  final String orderStatus;
  @override
  @JsonKey(name: "totalAmount")
  final double totalAmount;
  final List<OrderDetailsListModel> _data;
  @override
  @JsonKey()
  List<OrderDetailsListModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'OrderDetailsModel(orderNo: $orderNo, orderDate: $orderDate, custCode: $custCode, billingAddress: $billingAddress, name: $name, orderStatus: $orderStatus, totalAmount: $totalAmount, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderDetailsModelImpl &&
            (identical(other.orderNo, orderNo) || other.orderNo == orderNo) &&
            (identical(other.orderDate, orderDate) ||
                other.orderDate == orderDate) &&
            (identical(other.custCode, custCode) ||
                other.custCode == custCode) &&
            (identical(other.billingAddress, billingAddress) ||
                other.billingAddress == billingAddress) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.orderStatus, orderStatus) ||
                other.orderStatus == orderStatus) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      orderNo,
      orderDate,
      custCode,
      billingAddress,
      name,
      orderStatus,
      totalAmount,
      const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderDetailsModelImplCopyWith<_$OrderDetailsModelImpl> get copyWith =>
      __$$OrderDetailsModelImplCopyWithImpl<_$OrderDetailsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _OrderDetailsModel implements OrderDetailsModel {
  const factory _OrderDetailsModel(
      {@JsonKey(name: "order_no") final String orderNo,
      @JsonKey(name: "order_date") final String orderDate,
      @JsonKey(name: "customer_code") final String custCode,
      @JsonKey(name: "bill_addr") final String billingAddress,
      @JsonKey(name: "name") final String name,
      @JsonKey(name: "order_status") final String orderStatus,
      @JsonKey(name: "totalAmount") final double totalAmount,
      final List<OrderDetailsListModel> data}) = _$OrderDetailsModelImpl;

  factory _OrderDetailsModel.fromJson(Map<String, dynamic> json) =
      _$OrderDetailsModelImpl.fromJson;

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
  @JsonKey(name: "bill_addr")
  String get billingAddress;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "order_status")
  String get orderStatus;
  @override
  @JsonKey(name: "totalAmount")
  double get totalAmount;
  @override
  List<OrderDetailsListModel> get data;
  @override
  @JsonKey(ignore: true)
  _$$OrderDetailsModelImplCopyWith<_$OrderDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
