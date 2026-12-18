// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'iot_analytics_tabledata_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IotAnalyticsTabledataModel _$IotAnalyticsTabledataModelFromJson(
    Map<String, dynamic> json) {
  return _IotAnalyticsTabledataModel.fromJson(json);
}

/// @nodoc
mixin _$IotAnalyticsTabledataModel {
  @JsonKey(name: "deviceid")
  String get deviceId => throw _privateConstructorUsedError;
  @JsonKey(name: "from_date")
  String get fromDate => throw _privateConstructorUsedError;
  @JsonKey(name: "to_date")
  String get toDate => throw _privateConstructorUsedError;
  @JsonKey(name: "total_records")
  int get totalRecords => throw _privateConstructorUsedError;
  @JsonKey(name: "pdf_url")
  String get pdfUrl => throw _privateConstructorUsedError;
  List<IotAnalyticsTabledataListModel> get table_data =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IotAnalyticsTabledataModelCopyWith<IotAnalyticsTabledataModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IotAnalyticsTabledataModelCopyWith<$Res> {
  factory $IotAnalyticsTabledataModelCopyWith(IotAnalyticsTabledataModel value,
          $Res Function(IotAnalyticsTabledataModel) then) =
      _$IotAnalyticsTabledataModelCopyWithImpl<$Res,
          IotAnalyticsTabledataModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "deviceid") String deviceId,
      @JsonKey(name: "from_date") String fromDate,
      @JsonKey(name: "to_date") String toDate,
      @JsonKey(name: "total_records") int totalRecords,
      @JsonKey(name: "pdf_url") String pdfUrl,
      List<IotAnalyticsTabledataListModel> table_data});
}

/// @nodoc
class _$IotAnalyticsTabledataModelCopyWithImpl<$Res,
        $Val extends IotAnalyticsTabledataModel>
    implements $IotAnalyticsTabledataModelCopyWith<$Res> {
  _$IotAnalyticsTabledataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? fromDate = null,
    Object? toDate = null,
    Object? totalRecords = null,
    Object? pdfUrl = null,
    Object? table_data = null,
  }) {
    return _then(_value.copyWith(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      fromDate: null == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as String,
      toDate: null == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as String,
      totalRecords: null == totalRecords
          ? _value.totalRecords
          : totalRecords // ignore: cast_nullable_to_non_nullable
              as int,
      pdfUrl: null == pdfUrl
          ? _value.pdfUrl
          : pdfUrl // ignore: cast_nullable_to_non_nullable
              as String,
      table_data: null == table_data
          ? _value.table_data
          : table_data // ignore: cast_nullable_to_non_nullable
              as List<IotAnalyticsTabledataListModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IotAnalyticsTabledataModelImplCopyWith<$Res>
    implements $IotAnalyticsTabledataModelCopyWith<$Res> {
  factory _$$IotAnalyticsTabledataModelImplCopyWith(
          _$IotAnalyticsTabledataModelImpl value,
          $Res Function(_$IotAnalyticsTabledataModelImpl) then) =
      __$$IotAnalyticsTabledataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "deviceid") String deviceId,
      @JsonKey(name: "from_date") String fromDate,
      @JsonKey(name: "to_date") String toDate,
      @JsonKey(name: "total_records") int totalRecords,
      @JsonKey(name: "pdf_url") String pdfUrl,
      List<IotAnalyticsTabledataListModel> table_data});
}

/// @nodoc
class __$$IotAnalyticsTabledataModelImplCopyWithImpl<$Res>
    extends _$IotAnalyticsTabledataModelCopyWithImpl<$Res,
        _$IotAnalyticsTabledataModelImpl>
    implements _$$IotAnalyticsTabledataModelImplCopyWith<$Res> {
  __$$IotAnalyticsTabledataModelImplCopyWithImpl(
      _$IotAnalyticsTabledataModelImpl _value,
      $Res Function(_$IotAnalyticsTabledataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? fromDate = null,
    Object? toDate = null,
    Object? totalRecords = null,
    Object? pdfUrl = null,
    Object? table_data = null,
  }) {
    return _then(_$IotAnalyticsTabledataModelImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      fromDate: null == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as String,
      toDate: null == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as String,
      totalRecords: null == totalRecords
          ? _value.totalRecords
          : totalRecords // ignore: cast_nullable_to_non_nullable
              as int,
      pdfUrl: null == pdfUrl
          ? _value.pdfUrl
          : pdfUrl // ignore: cast_nullable_to_non_nullable
              as String,
      table_data: null == table_data
          ? _value._table_data
          : table_data // ignore: cast_nullable_to_non_nullable
              as List<IotAnalyticsTabledataListModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IotAnalyticsTabledataModelImpl implements _IotAnalyticsTabledataModel {
  const _$IotAnalyticsTabledataModelImpl(
      {@JsonKey(name: "deviceid") this.deviceId = "",
      @JsonKey(name: "from_date") this.fromDate = "",
      @JsonKey(name: "to_date") this.toDate = "",
      @JsonKey(name: "total_records") this.totalRecords = 0,
      @JsonKey(name: "pdf_url") this.pdfUrl = "",
      final List<IotAnalyticsTabledataListModel> table_data =
          const <IotAnalyticsTabledataListModel>[]})
      : _table_data = table_data;

  factory _$IotAnalyticsTabledataModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$IotAnalyticsTabledataModelImplFromJson(json);

  @override
  @JsonKey(name: "deviceid")
  final String deviceId;
  @override
  @JsonKey(name: "from_date")
  final String fromDate;
  @override
  @JsonKey(name: "to_date")
  final String toDate;
  @override
  @JsonKey(name: "total_records")
  final int totalRecords;
  @override
  @JsonKey(name: "pdf_url")
  final String pdfUrl;
  final List<IotAnalyticsTabledataListModel> _table_data;
  @override
  @JsonKey()
  List<IotAnalyticsTabledataListModel> get table_data {
    if (_table_data is EqualUnmodifiableListView) return _table_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_table_data);
  }

  @override
  String toString() {
    return 'IotAnalyticsTabledataModel(deviceId: $deviceId, fromDate: $fromDate, toDate: $toDate, totalRecords: $totalRecords, pdfUrl: $pdfUrl, table_data: $table_data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IotAnalyticsTabledataModelImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.fromDate, fromDate) ||
                other.fromDate == fromDate) &&
            (identical(other.toDate, toDate) || other.toDate == toDate) &&
            (identical(other.totalRecords, totalRecords) ||
                other.totalRecords == totalRecords) &&
            (identical(other.pdfUrl, pdfUrl) || other.pdfUrl == pdfUrl) &&
            const DeepCollectionEquality()
                .equals(other._table_data, _table_data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, deviceId, fromDate, toDate,
      totalRecords, pdfUrl, const DeepCollectionEquality().hash(_table_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IotAnalyticsTabledataModelImplCopyWith<_$IotAnalyticsTabledataModelImpl>
      get copyWith => __$$IotAnalyticsTabledataModelImplCopyWithImpl<
          _$IotAnalyticsTabledataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IotAnalyticsTabledataModelImplToJson(
      this,
    );
  }
}

abstract class _IotAnalyticsTabledataModel
    implements IotAnalyticsTabledataModel {
  const factory _IotAnalyticsTabledataModel(
          {@JsonKey(name: "deviceid") final String deviceId,
          @JsonKey(name: "from_date") final String fromDate,
          @JsonKey(name: "to_date") final String toDate,
          @JsonKey(name: "total_records") final int totalRecords,
          @JsonKey(name: "pdf_url") final String pdfUrl,
          final List<IotAnalyticsTabledataListModel> table_data}) =
      _$IotAnalyticsTabledataModelImpl;

  factory _IotAnalyticsTabledataModel.fromJson(Map<String, dynamic> json) =
      _$IotAnalyticsTabledataModelImpl.fromJson;

  @override
  @JsonKey(name: "deviceid")
  String get deviceId;
  @override
  @JsonKey(name: "from_date")
  String get fromDate;
  @override
  @JsonKey(name: "to_date")
  String get toDate;
  @override
  @JsonKey(name: "total_records")
  int get totalRecords;
  @override
  @JsonKey(name: "pdf_url")
  String get pdfUrl;
  @override
  List<IotAnalyticsTabledataListModel> get table_data;
  @override
  @JsonKey(ignore: true)
  _$$IotAnalyticsTabledataModelImplCopyWith<_$IotAnalyticsTabledataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
