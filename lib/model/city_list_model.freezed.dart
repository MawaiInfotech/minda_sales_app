// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'city_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CityListModel _$CityListModelFromJson(Map<String, dynamic> json) {
  return _CityListModel.fromJson(json);
}

/// @nodoc
mixin _$CityListModel {
  @JsonKey(name: "code")
  String get code => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CityListModelCopyWith<CityListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CityListModelCopyWith<$Res> {
  factory $CityListModelCopyWith(
          CityListModel value, $Res Function(CityListModel) then) =
      _$CityListModelCopyWithImpl<$Res, CityListModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "code") String code, @JsonKey(name: "name") String name});
}

/// @nodoc
class _$CityListModelCopyWithImpl<$Res, $Val extends CityListModel>
    implements $CityListModelCopyWith<$Res> {
  _$CityListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CityListModelImplCopyWith<$Res>
    implements $CityListModelCopyWith<$Res> {
  factory _$$CityListModelImplCopyWith(
          _$CityListModelImpl value, $Res Function(_$CityListModelImpl) then) =
      __$$CityListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "code") String code, @JsonKey(name: "name") String name});
}

/// @nodoc
class __$$CityListModelImplCopyWithImpl<$Res>
    extends _$CityListModelCopyWithImpl<$Res, _$CityListModelImpl>
    implements _$$CityListModelImplCopyWith<$Res> {
  __$$CityListModelImplCopyWithImpl(
      _$CityListModelImpl _value, $Res Function(_$CityListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
  }) {
    return _then(_$CityListModelImpl(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CityListModelImpl implements _CityListModel {
  const _$CityListModelImpl(
      {@JsonKey(name: "code") this.code = "",
      @JsonKey(name: "name") this.name = ""});

  factory _$CityListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CityListModelImplFromJson(json);

  @override
  @JsonKey(name: "code")
  final String code;
  @override
  @JsonKey(name: "name")
  final String name;

  @override
  String toString() {
    return 'CityListModel(code: $code, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CityListModelImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, code, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CityListModelImplCopyWith<_$CityListModelImpl> get copyWith =>
      __$$CityListModelImplCopyWithImpl<_$CityListModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CityListModelImplToJson(
      this,
    );
  }
}

abstract class _CityListModel implements CityListModel {
  const factory _CityListModel(
      {@JsonKey(name: "code") final String code,
      @JsonKey(name: "name") final String name}) = _$CityListModelImpl;

  factory _CityListModel.fromJson(Map<String, dynamic> json) =
      _$CityListModelImpl.fromJson;

  @override
  @JsonKey(name: "code")
  String get code;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$CityListModelImplCopyWith<_$CityListModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
