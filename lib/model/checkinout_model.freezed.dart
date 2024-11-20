// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkinout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CheckInOutModel _$CheckInOutModelFromJson(Map<String, dynamic> json) {
  return _CheckInOutModel.fromJson(json);
}

/// @nodoc
mixin _$CheckInOutModel {
  @JsonKey(name: "type")
  String get type => throw _privateConstructorUsedError;
  List<CheckInOutListModel> get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CheckInOutModelCopyWith<CheckInOutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInOutModelCopyWith<$Res> {
  factory $CheckInOutModelCopyWith(
          CheckInOutModel value, $Res Function(CheckInOutModel) then) =
      _$CheckInOutModelCopyWithImpl<$Res, CheckInOutModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "type") String type, List<CheckInOutListModel> data});
}

/// @nodoc
class _$CheckInOutModelCopyWithImpl<$Res, $Val extends CheckInOutModel>
    implements $CheckInOutModelCopyWith<$Res> {
  _$CheckInOutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CheckInOutListModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckInOutModelImplCopyWith<$Res>
    implements $CheckInOutModelCopyWith<$Res> {
  factory _$$CheckInOutModelImplCopyWith(_$CheckInOutModelImpl value,
          $Res Function(_$CheckInOutModelImpl) then) =
      __$$CheckInOutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "type") String type, List<CheckInOutListModel> data});
}

/// @nodoc
class __$$CheckInOutModelImplCopyWithImpl<$Res>
    extends _$CheckInOutModelCopyWithImpl<$Res, _$CheckInOutModelImpl>
    implements _$$CheckInOutModelImplCopyWith<$Res> {
  __$$CheckInOutModelImplCopyWithImpl(
      _$CheckInOutModelImpl _value, $Res Function(_$CheckInOutModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? data = null,
  }) {
    return _then(_$CheckInOutModelImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CheckInOutListModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckInOutModelImpl implements _CheckInOutModel {
  const _$CheckInOutModelImpl(
      {@JsonKey(name: "type") this.type = "",
      final List<CheckInOutListModel> data = const <CheckInOutListModel>[]})
      : _data = data;

  factory _$CheckInOutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckInOutModelImplFromJson(json);

  @override
  @JsonKey(name: "type")
  final String type;
  final List<CheckInOutListModel> _data;
  @override
  @JsonKey()
  List<CheckInOutListModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'CheckInOutModel(type: $type, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckInOutModelImpl &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, type, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckInOutModelImplCopyWith<_$CheckInOutModelImpl> get copyWith =>
      __$$CheckInOutModelImplCopyWithImpl<_$CheckInOutModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckInOutModelImplToJson(
      this,
    );
  }
}

abstract class _CheckInOutModel implements CheckInOutModel {
  const factory _CheckInOutModel(
      {@JsonKey(name: "type") final String type,
      final List<CheckInOutListModel> data}) = _$CheckInOutModelImpl;

  factory _CheckInOutModel.fromJson(Map<String, dynamic> json) =
      _$CheckInOutModelImpl.fromJson;

  @override
  @JsonKey(name: "type")
  String get type;
  @override
  List<CheckInOutListModel> get data;
  @override
  @JsonKey(ignore: true)
  _$$CheckInOutModelImplCopyWith<_$CheckInOutModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
