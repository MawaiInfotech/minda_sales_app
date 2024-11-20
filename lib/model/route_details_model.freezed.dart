// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'route_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RouteDetailsModel _$RouteDetailsModelFromJson(Map<String, dynamic> json) {
  return _RouteDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$RouteDetailsModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "emp_id")
  String get empId => throw _privateConstructorUsedError;
  @JsonKey(name: "fr_date")
  String get fromDate => throw _privateConstructorUsedError;
  @JsonKey(name: "route")
  String get route => throw _privateConstructorUsedError;
  @JsonKey(name: "to_date")
  String get toDate => throw _privateConstructorUsedError;
  @JsonKey(name: "editstatus")
  String get editStatus => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RouteDetailsModelCopyWith<RouteDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RouteDetailsModelCopyWith<$Res> {
  factory $RouteDetailsModelCopyWith(
          RouteDetailsModel value, $Res Function(RouteDetailsModel) then) =
      _$RouteDetailsModelCopyWithImpl<$Res, RouteDetailsModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "emp_id") String empId,
      @JsonKey(name: "fr_date") String fromDate,
      @JsonKey(name: "route") String route,
      @JsonKey(name: "to_date") String toDate,
      @JsonKey(name: "editstatus") String editStatus});
}

/// @nodoc
class _$RouteDetailsModelCopyWithImpl<$Res, $Val extends RouteDetailsModel>
    implements $RouteDetailsModelCopyWith<$Res> {
  _$RouteDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? empId = null,
    Object? fromDate = null,
    Object? route = null,
    Object? toDate = null,
    Object? editStatus = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      empId: null == empId
          ? _value.empId
          : empId // ignore: cast_nullable_to_non_nullable
              as String,
      fromDate: null == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as String,
      route: null == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as String,
      toDate: null == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as String,
      editStatus: null == editStatus
          ? _value.editStatus
          : editStatus // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RouteDetailsModelImplCopyWith<$Res>
    implements $RouteDetailsModelCopyWith<$Res> {
  factory _$$RouteDetailsModelImplCopyWith(_$RouteDetailsModelImpl value,
          $Res Function(_$RouteDetailsModelImpl) then) =
      __$$RouteDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "emp_id") String empId,
      @JsonKey(name: "fr_date") String fromDate,
      @JsonKey(name: "route") String route,
      @JsonKey(name: "to_date") String toDate,
      @JsonKey(name: "editstatus") String editStatus});
}

/// @nodoc
class __$$RouteDetailsModelImplCopyWithImpl<$Res>
    extends _$RouteDetailsModelCopyWithImpl<$Res, _$RouteDetailsModelImpl>
    implements _$$RouteDetailsModelImplCopyWith<$Res> {
  __$$RouteDetailsModelImplCopyWithImpl(_$RouteDetailsModelImpl _value,
      $Res Function(_$RouteDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? empId = null,
    Object? fromDate = null,
    Object? route = null,
    Object? toDate = null,
    Object? editStatus = null,
  }) {
    return _then(_$RouteDetailsModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      empId: null == empId
          ? _value.empId
          : empId // ignore: cast_nullable_to_non_nullable
              as String,
      fromDate: null == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as String,
      route: null == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as String,
      toDate: null == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as String,
      editStatus: null == editStatus
          ? _value.editStatus
          : editStatus // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RouteDetailsModelImpl implements _RouteDetailsModel {
  const _$RouteDetailsModelImpl(
      {@JsonKey(name: "id") this.id = 0,
      @JsonKey(name: "emp_id") this.empId = "",
      @JsonKey(name: "fr_date") this.fromDate = "",
      @JsonKey(name: "route") this.route = "",
      @JsonKey(name: "to_date") this.toDate = "",
      @JsonKey(name: "editstatus") this.editStatus = ""});

  factory _$RouteDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RouteDetailsModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "emp_id")
  final String empId;
  @override
  @JsonKey(name: "fr_date")
  final String fromDate;
  @override
  @JsonKey(name: "route")
  final String route;
  @override
  @JsonKey(name: "to_date")
  final String toDate;
  @override
  @JsonKey(name: "editstatus")
  final String editStatus;

  @override
  String toString() {
    return 'RouteDetailsModel(id: $id, empId: $empId, fromDate: $fromDate, route: $route, toDate: $toDate, editStatus: $editStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RouteDetailsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.empId, empId) || other.empId == empId) &&
            (identical(other.fromDate, fromDate) ||
                other.fromDate == fromDate) &&
            (identical(other.route, route) || other.route == route) &&
            (identical(other.toDate, toDate) || other.toDate == toDate) &&
            (identical(other.editStatus, editStatus) ||
                other.editStatus == editStatus));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, empId, fromDate, route, toDate, editStatus);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RouteDetailsModelImplCopyWith<_$RouteDetailsModelImpl> get copyWith =>
      __$$RouteDetailsModelImplCopyWithImpl<_$RouteDetailsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RouteDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _RouteDetailsModel implements RouteDetailsModel {
  const factory _RouteDetailsModel(
          {@JsonKey(name: "id") final int id,
          @JsonKey(name: "emp_id") final String empId,
          @JsonKey(name: "fr_date") final String fromDate,
          @JsonKey(name: "route") final String route,
          @JsonKey(name: "to_date") final String toDate,
          @JsonKey(name: "editstatus") final String editStatus}) =
      _$RouteDetailsModelImpl;

  factory _RouteDetailsModel.fromJson(Map<String, dynamic> json) =
      _$RouteDetailsModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "emp_id")
  String get empId;
  @override
  @JsonKey(name: "fr_date")
  String get fromDate;
  @override
  @JsonKey(name: "route")
  String get route;
  @override
  @JsonKey(name: "to_date")
  String get toDate;
  @override
  @JsonKey(name: "editstatus")
  String get editStatus;
  @override
  @JsonKey(ignore: true)
  _$$RouteDetailsModelImplCopyWith<_$RouteDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
