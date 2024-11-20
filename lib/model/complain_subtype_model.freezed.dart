// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complain_subtype_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ComplainSubtypeModel _$ComplainSubtypeModelFromJson(Map<String, dynamic> json) {
  return _ComplainSubtypeModel.fromJson(json);
}

/// @nodoc
mixin _$ComplainSubtypeModel {
  @JsonKey(name: "control_code")
  String get controlCode => throw _privateConstructorUsedError;
  @JsonKey(name: "meaning")
  String get meaning => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ComplainSubtypeModelCopyWith<ComplainSubtypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplainSubtypeModelCopyWith<$Res> {
  factory $ComplainSubtypeModelCopyWith(ComplainSubtypeModel value,
          $Res Function(ComplainSubtypeModel) then) =
      _$ComplainSubtypeModelCopyWithImpl<$Res, ComplainSubtypeModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "control_code") String controlCode,
      @JsonKey(name: "meaning") String meaning});
}

/// @nodoc
class _$ComplainSubtypeModelCopyWithImpl<$Res,
        $Val extends ComplainSubtypeModel>
    implements $ComplainSubtypeModelCopyWith<$Res> {
  _$ComplainSubtypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? controlCode = null,
    Object? meaning = null,
  }) {
    return _then(_value.copyWith(
      controlCode: null == controlCode
          ? _value.controlCode
          : controlCode // ignore: cast_nullable_to_non_nullable
              as String,
      meaning: null == meaning
          ? _value.meaning
          : meaning // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ComplainSubtypeModelImplCopyWith<$Res>
    implements $ComplainSubtypeModelCopyWith<$Res> {
  factory _$$ComplainSubtypeModelImplCopyWith(_$ComplainSubtypeModelImpl value,
          $Res Function(_$ComplainSubtypeModelImpl) then) =
      __$$ComplainSubtypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "control_code") String controlCode,
      @JsonKey(name: "meaning") String meaning});
}

/// @nodoc
class __$$ComplainSubtypeModelImplCopyWithImpl<$Res>
    extends _$ComplainSubtypeModelCopyWithImpl<$Res, _$ComplainSubtypeModelImpl>
    implements _$$ComplainSubtypeModelImplCopyWith<$Res> {
  __$$ComplainSubtypeModelImplCopyWithImpl(_$ComplainSubtypeModelImpl _value,
      $Res Function(_$ComplainSubtypeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? controlCode = null,
    Object? meaning = null,
  }) {
    return _then(_$ComplainSubtypeModelImpl(
      controlCode: null == controlCode
          ? _value.controlCode
          : controlCode // ignore: cast_nullable_to_non_nullable
              as String,
      meaning: null == meaning
          ? _value.meaning
          : meaning // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ComplainSubtypeModelImpl implements _ComplainSubtypeModel {
  const _$ComplainSubtypeModelImpl(
      {@JsonKey(name: "control_code") this.controlCode = "",
      @JsonKey(name: "meaning") this.meaning = ""});

  factory _$ComplainSubtypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ComplainSubtypeModelImplFromJson(json);

  @override
  @JsonKey(name: "control_code")
  final String controlCode;
  @override
  @JsonKey(name: "meaning")
  final String meaning;

  @override
  String toString() {
    return 'ComplainSubtypeModel(controlCode: $controlCode, meaning: $meaning)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComplainSubtypeModelImpl &&
            (identical(other.controlCode, controlCode) ||
                other.controlCode == controlCode) &&
            (identical(other.meaning, meaning) || other.meaning == meaning));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, controlCode, meaning);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ComplainSubtypeModelImplCopyWith<_$ComplainSubtypeModelImpl>
      get copyWith =>
          __$$ComplainSubtypeModelImplCopyWithImpl<_$ComplainSubtypeModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ComplainSubtypeModelImplToJson(
      this,
    );
  }
}

abstract class _ComplainSubtypeModel implements ComplainSubtypeModel {
  const factory _ComplainSubtypeModel(
          {@JsonKey(name: "control_code") final String controlCode,
          @JsonKey(name: "meaning") final String meaning}) =
      _$ComplainSubtypeModelImpl;

  factory _ComplainSubtypeModel.fromJson(Map<String, dynamic> json) =
      _$ComplainSubtypeModelImpl.fromJson;

  @override
  @JsonKey(name: "control_code")
  String get controlCode;
  @override
  @JsonKey(name: "meaning")
  String get meaning;
  @override
  @JsonKey(ignore: true)
  _$$ComplainSubtypeModelImplCopyWith<_$ComplainSubtypeModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
