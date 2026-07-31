// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_chart_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeviceChartModel _$DeviceChartModelFromJson(Map<String, dynamic> json) {
  return _DeviceChartModel.fromJson(json);
}

/// @nodoc
mixin _$DeviceChartModel {
  bool get status => throw _privateConstructorUsedError;
  String get filter => throw _privateConstructorUsedError;
  @JsonKey(name: "deviceid")
  String get deviceId => throw _privateConstructorUsedError;
  @JsonKey(name: "total_records")
  int get totalRecords => throw _privateConstructorUsedError;
  DeviceChart get chart => throw _privateConstructorUsedError;
  @JsonKey(name: "table_data")
  List<DeviceTableData> get tableData => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeviceChartModelCopyWith<DeviceChartModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceChartModelCopyWith<$Res> {
  factory $DeviceChartModelCopyWith(
          DeviceChartModel value, $Res Function(DeviceChartModel) then) =
      _$DeviceChartModelCopyWithImpl<$Res, DeviceChartModel>;
  @useResult
  $Res call(
      {bool status,
      String filter,
      @JsonKey(name: "deviceid") String deviceId,
      @JsonKey(name: "total_records") int totalRecords,
      DeviceChart chart,
      @JsonKey(name: "table_data") List<DeviceTableData> tableData});

  $DeviceChartCopyWith<$Res> get chart;
}

/// @nodoc
class _$DeviceChartModelCopyWithImpl<$Res, $Val extends DeviceChartModel>
    implements $DeviceChartModelCopyWith<$Res> {
  _$DeviceChartModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? filter = null,
    Object? deviceId = null,
    Object? totalRecords = null,
    Object? chart = null,
    Object? tableData = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      totalRecords: null == totalRecords
          ? _value.totalRecords
          : totalRecords // ignore: cast_nullable_to_non_nullable
              as int,
      chart: null == chart
          ? _value.chart
          : chart // ignore: cast_nullable_to_non_nullable
              as DeviceChart,
      tableData: null == tableData
          ? _value.tableData
          : tableData // ignore: cast_nullable_to_non_nullable
              as List<DeviceTableData>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DeviceChartCopyWith<$Res> get chart {
    return $DeviceChartCopyWith<$Res>(_value.chart, (value) {
      return _then(_value.copyWith(chart: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DeviceChartModelImplCopyWith<$Res>
    implements $DeviceChartModelCopyWith<$Res> {
  factory _$$DeviceChartModelImplCopyWith(_$DeviceChartModelImpl value,
          $Res Function(_$DeviceChartModelImpl) then) =
      __$$DeviceChartModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool status,
      String filter,
      @JsonKey(name: "deviceid") String deviceId,
      @JsonKey(name: "total_records") int totalRecords,
      DeviceChart chart,
      @JsonKey(name: "table_data") List<DeviceTableData> tableData});

  @override
  $DeviceChartCopyWith<$Res> get chart;
}

/// @nodoc
class __$$DeviceChartModelImplCopyWithImpl<$Res>
    extends _$DeviceChartModelCopyWithImpl<$Res, _$DeviceChartModelImpl>
    implements _$$DeviceChartModelImplCopyWith<$Res> {
  __$$DeviceChartModelImplCopyWithImpl(_$DeviceChartModelImpl _value,
      $Res Function(_$DeviceChartModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? filter = null,
    Object? deviceId = null,
    Object? totalRecords = null,
    Object? chart = null,
    Object? tableData = null,
  }) {
    return _then(_$DeviceChartModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      totalRecords: null == totalRecords
          ? _value.totalRecords
          : totalRecords // ignore: cast_nullable_to_non_nullable
              as int,
      chart: null == chart
          ? _value.chart
          : chart // ignore: cast_nullable_to_non_nullable
              as DeviceChart,
      tableData: null == tableData
          ? _value._tableData
          : tableData // ignore: cast_nullable_to_non_nullable
              as List<DeviceTableData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceChartModelImpl implements _DeviceChartModel {
  const _$DeviceChartModelImpl(
      {this.status = false,
      this.filter = "",
      @JsonKey(name: "deviceid") this.deviceId = "",
      @JsonKey(name: "total_records") this.totalRecords = 0,
      this.chart = const DeviceChart(),
      @JsonKey(name: "table_data")
      final List<DeviceTableData> tableData = const []})
      : _tableData = tableData;

  factory _$DeviceChartModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceChartModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String filter;
  @override
  @JsonKey(name: "deviceid")
  final String deviceId;
  @override
  @JsonKey(name: "total_records")
  final int totalRecords;
  @override
  @JsonKey()
  final DeviceChart chart;
  final List<DeviceTableData> _tableData;
  @override
  @JsonKey(name: "table_data")
  List<DeviceTableData> get tableData {
    if (_tableData is EqualUnmodifiableListView) return _tableData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tableData);
  }

  @override
  String toString() {
    return 'DeviceChartModel(status: $status, filter: $filter, deviceId: $deviceId, totalRecords: $totalRecords, chart: $chart, tableData: $tableData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceChartModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.filter, filter) || other.filter == filter) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.totalRecords, totalRecords) ||
                other.totalRecords == totalRecords) &&
            (identical(other.chart, chart) || other.chart == chart) &&
            const DeepCollectionEquality()
                .equals(other._tableData, _tableData));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, filter, deviceId,
      totalRecords, chart, const DeepCollectionEquality().hash(_tableData));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceChartModelImplCopyWith<_$DeviceChartModelImpl> get copyWith =>
      __$$DeviceChartModelImplCopyWithImpl<_$DeviceChartModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceChartModelImplToJson(
      this,
    );
  }
}

abstract class _DeviceChartModel implements DeviceChartModel {
  const factory _DeviceChartModel(
          {final bool status,
          final String filter,
          @JsonKey(name: "deviceid") final String deviceId,
          @JsonKey(name: "total_records") final int totalRecords,
          final DeviceChart chart,
          @JsonKey(name: "table_data") final List<DeviceTableData> tableData}) =
      _$DeviceChartModelImpl;

  factory _DeviceChartModel.fromJson(Map<String, dynamic> json) =
      _$DeviceChartModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get filter;
  @override
  @JsonKey(name: "deviceid")
  String get deviceId;
  @override
  @JsonKey(name: "total_records")
  int get totalRecords;
  @override
  DeviceChart get chart;
  @override
  @JsonKey(name: "table_data")
  List<DeviceTableData> get tableData;
  @override
  @JsonKey(ignore: true)
  _$$DeviceChartModelImplCopyWith<_$DeviceChartModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeviceChart _$DeviceChartFromJson(Map<String, dynamic> json) {
  return _DeviceChart.fromJson(json);
}

/// @nodoc
mixin _$DeviceChart {
  List<String> get labels => throw _privateConstructorUsedError;
  @JsonKey(name: "keycount")
  List<int> get keyCount => throw _privateConstructorUsedError;
  @JsonKey(name: "flatcut")
  List<int> get flatCut => throw _privateConstructorUsedError;
  @JsonKey(name: "bitcut")
  List<int> get bitCut => throw _privateConstructorUsedError;
  @JsonKey(name: "singleside")
  List<int> get singleSide => throw _privateConstructorUsedError;
  @JsonKey(name: "doubleside")
  List<int> get doubleSide => throw _privateConstructorUsedError;
  List<double> get energy => throw _privateConstructorUsedError;
  List<int> get runtime => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeviceChartCopyWith<DeviceChart> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceChartCopyWith<$Res> {
  factory $DeviceChartCopyWith(
          DeviceChart value, $Res Function(DeviceChart) then) =
      _$DeviceChartCopyWithImpl<$Res, DeviceChart>;
  @useResult
  $Res call(
      {List<String> labels,
      @JsonKey(name: "keycount") List<int> keyCount,
      @JsonKey(name: "flatcut") List<int> flatCut,
      @JsonKey(name: "bitcut") List<int> bitCut,
      @JsonKey(name: "singleside") List<int> singleSide,
      @JsonKey(name: "doubleside") List<int> doubleSide,
      List<double> energy,
      List<int> runtime});
}

/// @nodoc
class _$DeviceChartCopyWithImpl<$Res, $Val extends DeviceChart>
    implements $DeviceChartCopyWith<$Res> {
  _$DeviceChartCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? labels = null,
    Object? keyCount = null,
    Object? flatCut = null,
    Object? bitCut = null,
    Object? singleSide = null,
    Object? doubleSide = null,
    Object? energy = null,
    Object? runtime = null,
  }) {
    return _then(_value.copyWith(
      labels: null == labels
          ? _value.labels
          : labels // ignore: cast_nullable_to_non_nullable
              as List<String>,
      keyCount: null == keyCount
          ? _value.keyCount
          : keyCount // ignore: cast_nullable_to_non_nullable
              as List<int>,
      flatCut: null == flatCut
          ? _value.flatCut
          : flatCut // ignore: cast_nullable_to_non_nullable
              as List<int>,
      bitCut: null == bitCut
          ? _value.bitCut
          : bitCut // ignore: cast_nullable_to_non_nullable
              as List<int>,
      singleSide: null == singleSide
          ? _value.singleSide
          : singleSide // ignore: cast_nullable_to_non_nullable
              as List<int>,
      doubleSide: null == doubleSide
          ? _value.doubleSide
          : doubleSide // ignore: cast_nullable_to_non_nullable
              as List<int>,
      energy: null == energy
          ? _value.energy
          : energy // ignore: cast_nullable_to_non_nullable
              as List<double>,
      runtime: null == runtime
          ? _value.runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceChartImplCopyWith<$Res>
    implements $DeviceChartCopyWith<$Res> {
  factory _$$DeviceChartImplCopyWith(
          _$DeviceChartImpl value, $Res Function(_$DeviceChartImpl) then) =
      __$$DeviceChartImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<String> labels,
      @JsonKey(name: "keycount") List<int> keyCount,
      @JsonKey(name: "flatcut") List<int> flatCut,
      @JsonKey(name: "bitcut") List<int> bitCut,
      @JsonKey(name: "singleside") List<int> singleSide,
      @JsonKey(name: "doubleside") List<int> doubleSide,
      List<double> energy,
      List<int> runtime});
}

/// @nodoc
class __$$DeviceChartImplCopyWithImpl<$Res>
    extends _$DeviceChartCopyWithImpl<$Res, _$DeviceChartImpl>
    implements _$$DeviceChartImplCopyWith<$Res> {
  __$$DeviceChartImplCopyWithImpl(
      _$DeviceChartImpl _value, $Res Function(_$DeviceChartImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? labels = null,
    Object? keyCount = null,
    Object? flatCut = null,
    Object? bitCut = null,
    Object? singleSide = null,
    Object? doubleSide = null,
    Object? energy = null,
    Object? runtime = null,
  }) {
    return _then(_$DeviceChartImpl(
      labels: null == labels
          ? _value._labels
          : labels // ignore: cast_nullable_to_non_nullable
              as List<String>,
      keyCount: null == keyCount
          ? _value._keyCount
          : keyCount // ignore: cast_nullable_to_non_nullable
              as List<int>,
      flatCut: null == flatCut
          ? _value._flatCut
          : flatCut // ignore: cast_nullable_to_non_nullable
              as List<int>,
      bitCut: null == bitCut
          ? _value._bitCut
          : bitCut // ignore: cast_nullable_to_non_nullable
              as List<int>,
      singleSide: null == singleSide
          ? _value._singleSide
          : singleSide // ignore: cast_nullable_to_non_nullable
              as List<int>,
      doubleSide: null == doubleSide
          ? _value._doubleSide
          : doubleSide // ignore: cast_nullable_to_non_nullable
              as List<int>,
      energy: null == energy
          ? _value._energy
          : energy // ignore: cast_nullable_to_non_nullable
              as List<double>,
      runtime: null == runtime
          ? _value._runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceChartImpl implements _DeviceChart {
  const _$DeviceChartImpl(
      {final List<String> labels = const [],
      @JsonKey(name: "keycount") final List<int> keyCount = const [],
      @JsonKey(name: "flatcut") final List<int> flatCut = const [],
      @JsonKey(name: "bitcut") final List<int> bitCut = const [],
      @JsonKey(name: "singleside") final List<int> singleSide = const [],
      @JsonKey(name: "doubleside") final List<int> doubleSide = const [],
      final List<double> energy = const [],
      final List<int> runtime = const []})
      : _labels = labels,
        _keyCount = keyCount,
        _flatCut = flatCut,
        _bitCut = bitCut,
        _singleSide = singleSide,
        _doubleSide = doubleSide,
        _energy = energy,
        _runtime = runtime;

  factory _$DeviceChartImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceChartImplFromJson(json);

  final List<String> _labels;
  @override
  @JsonKey()
  List<String> get labels {
    if (_labels is EqualUnmodifiableListView) return _labels;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_labels);
  }

  final List<int> _keyCount;
  @override
  @JsonKey(name: "keycount")
  List<int> get keyCount {
    if (_keyCount is EqualUnmodifiableListView) return _keyCount;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_keyCount);
  }

  final List<int> _flatCut;
  @override
  @JsonKey(name: "flatcut")
  List<int> get flatCut {
    if (_flatCut is EqualUnmodifiableListView) return _flatCut;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_flatCut);
  }

  final List<int> _bitCut;
  @override
  @JsonKey(name: "bitcut")
  List<int> get bitCut {
    if (_bitCut is EqualUnmodifiableListView) return _bitCut;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bitCut);
  }

  final List<int> _singleSide;
  @override
  @JsonKey(name: "singleside")
  List<int> get singleSide {
    if (_singleSide is EqualUnmodifiableListView) return _singleSide;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_singleSide);
  }

  final List<int> _doubleSide;
  @override
  @JsonKey(name: "doubleside")
  List<int> get doubleSide {
    if (_doubleSide is EqualUnmodifiableListView) return _doubleSide;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_doubleSide);
  }

  final List<double> _energy;
  @override
  @JsonKey()
  List<double> get energy {
    if (_energy is EqualUnmodifiableListView) return _energy;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_energy);
  }

  final List<int> _runtime;
  @override
  @JsonKey()
  List<int> get runtime {
    if (_runtime is EqualUnmodifiableListView) return _runtime;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_runtime);
  }

  @override
  String toString() {
    return 'DeviceChart(labels: $labels, keyCount: $keyCount, flatCut: $flatCut, bitCut: $bitCut, singleSide: $singleSide, doubleSide: $doubleSide, energy: $energy, runtime: $runtime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceChartImpl &&
            const DeepCollectionEquality().equals(other._labels, _labels) &&
            const DeepCollectionEquality().equals(other._keyCount, _keyCount) &&
            const DeepCollectionEquality().equals(other._flatCut, _flatCut) &&
            const DeepCollectionEquality().equals(other._bitCut, _bitCut) &&
            const DeepCollectionEquality()
                .equals(other._singleSide, _singleSide) &&
            const DeepCollectionEquality()
                .equals(other._doubleSide, _doubleSide) &&
            const DeepCollectionEquality().equals(other._energy, _energy) &&
            const DeepCollectionEquality().equals(other._runtime, _runtime));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_labels),
      const DeepCollectionEquality().hash(_keyCount),
      const DeepCollectionEquality().hash(_flatCut),
      const DeepCollectionEquality().hash(_bitCut),
      const DeepCollectionEquality().hash(_singleSide),
      const DeepCollectionEquality().hash(_doubleSide),
      const DeepCollectionEquality().hash(_energy),
      const DeepCollectionEquality().hash(_runtime));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceChartImplCopyWith<_$DeviceChartImpl> get copyWith =>
      __$$DeviceChartImplCopyWithImpl<_$DeviceChartImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceChartImplToJson(
      this,
    );
  }
}

abstract class _DeviceChart implements DeviceChart {
  const factory _DeviceChart(
      {final List<String> labels,
      @JsonKey(name: "keycount") final List<int> keyCount,
      @JsonKey(name: "flatcut") final List<int> flatCut,
      @JsonKey(name: "bitcut") final List<int> bitCut,
      @JsonKey(name: "singleside") final List<int> singleSide,
      @JsonKey(name: "doubleside") final List<int> doubleSide,
      final List<double> energy,
      final List<int> runtime}) = _$DeviceChartImpl;

  factory _DeviceChart.fromJson(Map<String, dynamic> json) =
      _$DeviceChartImpl.fromJson;

  @override
  List<String> get labels;
  @override
  @JsonKey(name: "keycount")
  List<int> get keyCount;
  @override
  @JsonKey(name: "flatcut")
  List<int> get flatCut;
  @override
  @JsonKey(name: "bitcut")
  List<int> get bitCut;
  @override
  @JsonKey(name: "singleside")
  List<int> get singleSide;
  @override
  @JsonKey(name: "doubleside")
  List<int> get doubleSide;
  @override
  List<double> get energy;
  @override
  List<int> get runtime;
  @override
  @JsonKey(ignore: true)
  _$$DeviceChartImplCopyWith<_$DeviceChartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeviceTableData _$DeviceTableDataFromJson(Map<String, dynamic> json) {
  return _DeviceTableData.fromJson(json);
}

/// @nodoc
mixin _$DeviceTableData {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: "deviceid")
  String get deviceId => throw _privateConstructorUsedError;
  String get keycount => throw _privateConstructorUsedError;
  @JsonKey(name: "production_qty")
  String get productionQty => throw _privateConstructorUsedError;
  String get runtime => throw _privateConstructorUsedError;
  String get bitcut => throw _privateConstructorUsedError;
  String get flatcut => throw _privateConstructorUsedError;
  String get singleside => throw _privateConstructorUsedError;
  String get doubleside => throw _privateConstructorUsedError;
  String get energy => throw _privateConstructorUsedError;
  String get rssi => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get ver => throw _privateConstructorUsedError;
  @JsonKey(name: "production_date")
  String get productionDate => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  String get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeviceTableDataCopyWith<DeviceTableData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceTableDataCopyWith<$Res> {
  factory $DeviceTableDataCopyWith(
          DeviceTableData value, $Res Function(DeviceTableData) then) =
      _$DeviceTableDataCopyWithImpl<$Res, DeviceTableData>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: "deviceid") String deviceId,
      String keycount,
      @JsonKey(name: "production_qty") String productionQty,
      String runtime,
      String bitcut,
      String flatcut,
      String singleside,
      String doubleside,
      String energy,
      String rssi,
      String status,
      String ver,
      @JsonKey(name: "production_date") String productionDate,
      @JsonKey(name: "created_at") String createdAt,
      @JsonKey(name: "updated_at") String updatedAt});
}

/// @nodoc
class _$DeviceTableDataCopyWithImpl<$Res, $Val extends DeviceTableData>
    implements $DeviceTableDataCopyWith<$Res> {
  _$DeviceTableDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deviceId = null,
    Object? keycount = null,
    Object? productionQty = null,
    Object? runtime = null,
    Object? bitcut = null,
    Object? flatcut = null,
    Object? singleside = null,
    Object? doubleside = null,
    Object? energy = null,
    Object? rssi = null,
    Object? status = null,
    Object? ver = null,
    Object? productionDate = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      keycount: null == keycount
          ? _value.keycount
          : keycount // ignore: cast_nullable_to_non_nullable
              as String,
      productionQty: null == productionQty
          ? _value.productionQty
          : productionQty // ignore: cast_nullable_to_non_nullable
              as String,
      runtime: null == runtime
          ? _value.runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as String,
      bitcut: null == bitcut
          ? _value.bitcut
          : bitcut // ignore: cast_nullable_to_non_nullable
              as String,
      flatcut: null == flatcut
          ? _value.flatcut
          : flatcut // ignore: cast_nullable_to_non_nullable
              as String,
      singleside: null == singleside
          ? _value.singleside
          : singleside // ignore: cast_nullable_to_non_nullable
              as String,
      doubleside: null == doubleside
          ? _value.doubleside
          : doubleside // ignore: cast_nullable_to_non_nullable
              as String,
      energy: null == energy
          ? _value.energy
          : energy // ignore: cast_nullable_to_non_nullable
              as String,
      rssi: null == rssi
          ? _value.rssi
          : rssi // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      ver: null == ver
          ? _value.ver
          : ver // ignore: cast_nullable_to_non_nullable
              as String,
      productionDate: null == productionDate
          ? _value.productionDate
          : productionDate // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceTableDataImplCopyWith<$Res>
    implements $DeviceTableDataCopyWith<$Res> {
  factory _$$DeviceTableDataImplCopyWith(_$DeviceTableDataImpl value,
          $Res Function(_$DeviceTableDataImpl) then) =
      __$$DeviceTableDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: "deviceid") String deviceId,
      String keycount,
      @JsonKey(name: "production_qty") String productionQty,
      String runtime,
      String bitcut,
      String flatcut,
      String singleside,
      String doubleside,
      String energy,
      String rssi,
      String status,
      String ver,
      @JsonKey(name: "production_date") String productionDate,
      @JsonKey(name: "created_at") String createdAt,
      @JsonKey(name: "updated_at") String updatedAt});
}

/// @nodoc
class __$$DeviceTableDataImplCopyWithImpl<$Res>
    extends _$DeviceTableDataCopyWithImpl<$Res, _$DeviceTableDataImpl>
    implements _$$DeviceTableDataImplCopyWith<$Res> {
  __$$DeviceTableDataImplCopyWithImpl(
      _$DeviceTableDataImpl _value, $Res Function(_$DeviceTableDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deviceId = null,
    Object? keycount = null,
    Object? productionQty = null,
    Object? runtime = null,
    Object? bitcut = null,
    Object? flatcut = null,
    Object? singleside = null,
    Object? doubleside = null,
    Object? energy = null,
    Object? rssi = null,
    Object? status = null,
    Object? ver = null,
    Object? productionDate = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$DeviceTableDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      keycount: null == keycount
          ? _value.keycount
          : keycount // ignore: cast_nullable_to_non_nullable
              as String,
      productionQty: null == productionQty
          ? _value.productionQty
          : productionQty // ignore: cast_nullable_to_non_nullable
              as String,
      runtime: null == runtime
          ? _value.runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as String,
      bitcut: null == bitcut
          ? _value.bitcut
          : bitcut // ignore: cast_nullable_to_non_nullable
              as String,
      flatcut: null == flatcut
          ? _value.flatcut
          : flatcut // ignore: cast_nullable_to_non_nullable
              as String,
      singleside: null == singleside
          ? _value.singleside
          : singleside // ignore: cast_nullable_to_non_nullable
              as String,
      doubleside: null == doubleside
          ? _value.doubleside
          : doubleside // ignore: cast_nullable_to_non_nullable
              as String,
      energy: null == energy
          ? _value.energy
          : energy // ignore: cast_nullable_to_non_nullable
              as String,
      rssi: null == rssi
          ? _value.rssi
          : rssi // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      ver: null == ver
          ? _value.ver
          : ver // ignore: cast_nullable_to_non_nullable
              as String,
      productionDate: null == productionDate
          ? _value.productionDate
          : productionDate // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceTableDataImpl implements _DeviceTableData {
  const _$DeviceTableDataImpl(
      {this.id = "",
      @JsonKey(name: "deviceid") this.deviceId = "",
      this.keycount = "",
      @JsonKey(name: "production_qty") this.productionQty = "",
      this.runtime = "",
      this.bitcut = "",
      this.flatcut = "",
      this.singleside = "",
      this.doubleside = "",
      this.energy = "",
      this.rssi = "",
      this.status = "",
      this.ver = "",
      @JsonKey(name: "production_date") this.productionDate = "",
      @JsonKey(name: "created_at") this.createdAt = "",
      @JsonKey(name: "updated_at") this.updatedAt = ""});

  factory _$DeviceTableDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceTableDataImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey(name: "deviceid")
  final String deviceId;
  @override
  @JsonKey()
  final String keycount;
  @override
  @JsonKey(name: "production_qty")
  final String productionQty;
  @override
  @JsonKey()
  final String runtime;
  @override
  @JsonKey()
  final String bitcut;
  @override
  @JsonKey()
  final String flatcut;
  @override
  @JsonKey()
  final String singleside;
  @override
  @JsonKey()
  final String doubleside;
  @override
  @JsonKey()
  final String energy;
  @override
  @JsonKey()
  final String rssi;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String ver;
  @override
  @JsonKey(name: "production_date")
  final String productionDate;
  @override
  @JsonKey(name: "created_at")
  final String createdAt;
  @override
  @JsonKey(name: "updated_at")
  final String updatedAt;

  @override
  String toString() {
    return 'DeviceTableData(id: $id, deviceId: $deviceId, keycount: $keycount, productionQty: $productionQty, runtime: $runtime, bitcut: $bitcut, flatcut: $flatcut, singleside: $singleside, doubleside: $doubleside, energy: $energy, rssi: $rssi, status: $status, ver: $ver, productionDate: $productionDate, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceTableDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.keycount, keycount) ||
                other.keycount == keycount) &&
            (identical(other.productionQty, productionQty) ||
                other.productionQty == productionQty) &&
            (identical(other.runtime, runtime) || other.runtime == runtime) &&
            (identical(other.bitcut, bitcut) || other.bitcut == bitcut) &&
            (identical(other.flatcut, flatcut) || other.flatcut == flatcut) &&
            (identical(other.singleside, singleside) ||
                other.singleside == singleside) &&
            (identical(other.doubleside, doubleside) ||
                other.doubleside == doubleside) &&
            (identical(other.energy, energy) || other.energy == energy) &&
            (identical(other.rssi, rssi) || other.rssi == rssi) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.ver, ver) || other.ver == ver) &&
            (identical(other.productionDate, productionDate) ||
                other.productionDate == productionDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      deviceId,
      keycount,
      productionQty,
      runtime,
      bitcut,
      flatcut,
      singleside,
      doubleside,
      energy,
      rssi,
      status,
      ver,
      productionDate,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceTableDataImplCopyWith<_$DeviceTableDataImpl> get copyWith =>
      __$$DeviceTableDataImplCopyWithImpl<_$DeviceTableDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceTableDataImplToJson(
      this,
    );
  }
}

abstract class _DeviceTableData implements DeviceTableData {
  const factory _DeviceTableData(
          {final String id,
          @JsonKey(name: "deviceid") final String deviceId,
          final String keycount,
          @JsonKey(name: "production_qty") final String productionQty,
          final String runtime,
          final String bitcut,
          final String flatcut,
          final String singleside,
          final String doubleside,
          final String energy,
          final String rssi,
          final String status,
          final String ver,
          @JsonKey(name: "production_date") final String productionDate,
          @JsonKey(name: "created_at") final String createdAt,
          @JsonKey(name: "updated_at") final String updatedAt}) =
      _$DeviceTableDataImpl;

  factory _DeviceTableData.fromJson(Map<String, dynamic> json) =
      _$DeviceTableDataImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: "deviceid")
  String get deviceId;
  @override
  String get keycount;
  @override
  @JsonKey(name: "production_qty")
  String get productionQty;
  @override
  String get runtime;
  @override
  String get bitcut;
  @override
  String get flatcut;
  @override
  String get singleside;
  @override
  String get doubleside;
  @override
  String get energy;
  @override
  String get rssi;
  @override
  String get status;
  @override
  String get ver;
  @override
  @JsonKey(name: "production_date")
  String get productionDate;
  @override
  @JsonKey(name: "created_at")
  String get createdAt;
  @override
  @JsonKey(name: "updated_at")
  String get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$DeviceTableDataImplCopyWith<_$DeviceTableDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
