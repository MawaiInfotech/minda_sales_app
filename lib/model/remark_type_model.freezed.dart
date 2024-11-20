// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remark_type_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RemarkTypeModel _$RemarkTypeModelFromJson(Map<String, dynamic> json) {
  return _RemarkTypeModel.fromJson(json);
}

/// @nodoc
mixin _$RemarkTypeModel {
  @JsonKey(name: "meaning")
  String get meaning => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RemarkTypeModelCopyWith<RemarkTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RemarkTypeModelCopyWith<$Res> {
  factory $RemarkTypeModelCopyWith(
          RemarkTypeModel value, $Res Function(RemarkTypeModel) then) =
      _$RemarkTypeModelCopyWithImpl<$Res, RemarkTypeModel>;
  @useResult
  $Res call({@JsonKey(name: "meaning") String meaning});
}

/// @nodoc
class _$RemarkTypeModelCopyWithImpl<$Res, $Val extends RemarkTypeModel>
    implements $RemarkTypeModelCopyWith<$Res> {
  _$RemarkTypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meaning = null,
  }) {
    return _then(_value.copyWith(
      meaning: null == meaning
          ? _value.meaning
          : meaning // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RemarkTypeModelImplCopyWith<$Res>
    implements $RemarkTypeModelCopyWith<$Res> {
  factory _$$RemarkTypeModelImplCopyWith(_$RemarkTypeModelImpl value,
          $Res Function(_$RemarkTypeModelImpl) then) =
      __$$RemarkTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: "meaning") String meaning});
}

/// @nodoc
class __$$RemarkTypeModelImplCopyWithImpl<$Res>
    extends _$RemarkTypeModelCopyWithImpl<$Res, _$RemarkTypeModelImpl>
    implements _$$RemarkTypeModelImplCopyWith<$Res> {
  __$$RemarkTypeModelImplCopyWithImpl(
      _$RemarkTypeModelImpl _value, $Res Function(_$RemarkTypeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meaning = null,
  }) {
    return _then(_$RemarkTypeModelImpl(
      meaning: null == meaning
          ? _value.meaning
          : meaning // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RemarkTypeModelImpl implements _RemarkTypeModel {
  const _$RemarkTypeModelImpl({@JsonKey(name: "meaning") this.meaning = ""});

  factory _$RemarkTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RemarkTypeModelImplFromJson(json);

  @override
  @JsonKey(name: "meaning")
  final String meaning;

  @override
  String toString() {
    return 'RemarkTypeModel(meaning: $meaning)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RemarkTypeModelImpl &&
            (identical(other.meaning, meaning) || other.meaning == meaning));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, meaning);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RemarkTypeModelImplCopyWith<_$RemarkTypeModelImpl> get copyWith =>
      __$$RemarkTypeModelImplCopyWithImpl<_$RemarkTypeModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RemarkTypeModelImplToJson(
      this,
    );
  }
}

abstract class _RemarkTypeModel implements RemarkTypeModel {
  const factory _RemarkTypeModel(
      {@JsonKey(name: "meaning") final String meaning}) = _$RemarkTypeModelImpl;

  factory _RemarkTypeModel.fromJson(Map<String, dynamic> json) =
      _$RemarkTypeModelImpl.fromJson;

  @override
  @JsonKey(name: "meaning")
  String get meaning;
  @override
  @JsonKey(ignore: true)
  _$$RemarkTypeModelImplCopyWith<_$RemarkTypeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
