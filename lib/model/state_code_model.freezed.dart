// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'state_code_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StateCodeModel _$StateCodeModelFromJson(Map<String, dynamic> json) {
  return _StateCodeModel.fromJson(json);
}

/// @nodoc
mixin _$StateCodeModel {
  @JsonKey(name: "code")
  String get code => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StateCodeModelCopyWith<StateCodeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StateCodeModelCopyWith<$Res> {
  factory $StateCodeModelCopyWith(
          StateCodeModel value, $Res Function(StateCodeModel) then) =
      _$StateCodeModelCopyWithImpl<$Res, StateCodeModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "code") String code, @JsonKey(name: "name") String name});
}

/// @nodoc
class _$StateCodeModelCopyWithImpl<$Res, $Val extends StateCodeModel>
    implements $StateCodeModelCopyWith<$Res> {
  _$StateCodeModelCopyWithImpl(this._value, this._then);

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
abstract class _$$StateCodeModelImplCopyWith<$Res>
    implements $StateCodeModelCopyWith<$Res> {
  factory _$$StateCodeModelImplCopyWith(_$StateCodeModelImpl value,
          $Res Function(_$StateCodeModelImpl) then) =
      __$$StateCodeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "code") String code, @JsonKey(name: "name") String name});
}

/// @nodoc
class __$$StateCodeModelImplCopyWithImpl<$Res>
    extends _$StateCodeModelCopyWithImpl<$Res, _$StateCodeModelImpl>
    implements _$$StateCodeModelImplCopyWith<$Res> {
  __$$StateCodeModelImplCopyWithImpl(
      _$StateCodeModelImpl _value, $Res Function(_$StateCodeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
  }) {
    return _then(_$StateCodeModelImpl(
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
class _$StateCodeModelImpl implements _StateCodeModel {
  const _$StateCodeModelImpl(
      {@JsonKey(name: "code") this.code = "",
      @JsonKey(name: "name") this.name = ""});

  factory _$StateCodeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StateCodeModelImplFromJson(json);

  @override
  @JsonKey(name: "code")
  final String code;
  @override
  @JsonKey(name: "name")
  final String name;

  @override
  String toString() {
    return 'StateCodeModel(code: $code, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StateCodeModelImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, code, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StateCodeModelImplCopyWith<_$StateCodeModelImpl> get copyWith =>
      __$$StateCodeModelImplCopyWithImpl<_$StateCodeModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StateCodeModelImplToJson(
      this,
    );
  }
}

abstract class _StateCodeModel implements StateCodeModel {
  const factory _StateCodeModel(
      {@JsonKey(name: "code") final String code,
      @JsonKey(name: "name") final String name}) = _$StateCodeModelImpl;

  factory _StateCodeModel.fromJson(Map<String, dynamic> json) =
      _$StateCodeModelImpl.fromJson;

  @override
  @JsonKey(name: "code")
  String get code;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$StateCodeModelImplCopyWith<_$StateCodeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
