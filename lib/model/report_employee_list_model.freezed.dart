// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_employee_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReportEmployeeListModel _$ReportEmployeeListModelFromJson(
    Map<String, dynamic> json) {
  return _ReportEmployeeListModel.fromJson(json);
}

/// @nodoc
mixin _$ReportEmployeeListModel {
  @JsonKey(name: "emp_code")
  String get empCode => throw _privateConstructorUsedError;
  @JsonKey(name: "empl_name")
  String get empName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReportEmployeeListModelCopyWith<ReportEmployeeListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportEmployeeListModelCopyWith<$Res> {
  factory $ReportEmployeeListModelCopyWith(ReportEmployeeListModel value,
          $Res Function(ReportEmployeeListModel) then) =
      _$ReportEmployeeListModelCopyWithImpl<$Res, ReportEmployeeListModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "emp_code") String empCode,
      @JsonKey(name: "empl_name") String empName});
}

/// @nodoc
class _$ReportEmployeeListModelCopyWithImpl<$Res,
        $Val extends ReportEmployeeListModel>
    implements $ReportEmployeeListModelCopyWith<$Res> {
  _$ReportEmployeeListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? empCode = null,
    Object? empName = null,
  }) {
    return _then(_value.copyWith(
      empCode: null == empCode
          ? _value.empCode
          : empCode // ignore: cast_nullable_to_non_nullable
              as String,
      empName: null == empName
          ? _value.empName
          : empName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReportEmployeeListModelImplCopyWith<$Res>
    implements $ReportEmployeeListModelCopyWith<$Res> {
  factory _$$ReportEmployeeListModelImplCopyWith(
          _$ReportEmployeeListModelImpl value,
          $Res Function(_$ReportEmployeeListModelImpl) then) =
      __$$ReportEmployeeListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "emp_code") String empCode,
      @JsonKey(name: "empl_name") String empName});
}

/// @nodoc
class __$$ReportEmployeeListModelImplCopyWithImpl<$Res>
    extends _$ReportEmployeeListModelCopyWithImpl<$Res,
        _$ReportEmployeeListModelImpl>
    implements _$$ReportEmployeeListModelImplCopyWith<$Res> {
  __$$ReportEmployeeListModelImplCopyWithImpl(
      _$ReportEmployeeListModelImpl _value,
      $Res Function(_$ReportEmployeeListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? empCode = null,
    Object? empName = null,
  }) {
    return _then(_$ReportEmployeeListModelImpl(
      empCode: null == empCode
          ? _value.empCode
          : empCode // ignore: cast_nullable_to_non_nullable
              as String,
      empName: null == empName
          ? _value.empName
          : empName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportEmployeeListModelImpl implements _ReportEmployeeListModel {
  const _$ReportEmployeeListModelImpl(
      {@JsonKey(name: "emp_code") this.empCode = "",
      @JsonKey(name: "empl_name") this.empName = ""});

  factory _$ReportEmployeeListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportEmployeeListModelImplFromJson(json);

  @override
  @JsonKey(name: "emp_code")
  final String empCode;
  @override
  @JsonKey(name: "empl_name")
  final String empName;

  @override
  String toString() {
    return 'ReportEmployeeListModel(empCode: $empCode, empName: $empName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportEmployeeListModelImpl &&
            (identical(other.empCode, empCode) || other.empCode == empCode) &&
            (identical(other.empName, empName) || other.empName == empName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, empCode, empName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportEmployeeListModelImplCopyWith<_$ReportEmployeeListModelImpl>
      get copyWith => __$$ReportEmployeeListModelImplCopyWithImpl<
          _$ReportEmployeeListModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportEmployeeListModelImplToJson(
      this,
    );
  }
}

abstract class _ReportEmployeeListModel implements ReportEmployeeListModel {
  const factory _ReportEmployeeListModel(
          {@JsonKey(name: "emp_code") final String empCode,
          @JsonKey(name: "empl_name") final String empName}) =
      _$ReportEmployeeListModelImpl;

  factory _ReportEmployeeListModel.fromJson(Map<String, dynamic> json) =
      _$ReportEmployeeListModelImpl.fromJson;

  @override
  @JsonKey(name: "emp_code")
  String get empCode;
  @override
  @JsonKey(name: "empl_name")
  String get empName;
  @override
  @JsonKey(ignore: true)
  _$$ReportEmployeeListModelImplCopyWith<_$ReportEmployeeListModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
