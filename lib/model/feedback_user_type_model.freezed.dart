// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feedback_user_type_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FeedbackUserTypeModel _$FeedbackUserTypeModelFromJson(
    Map<String, dynamic> json) {
  return _FeedbackUserTypeModel.fromJson(json);
}

/// @nodoc
mixin _$FeedbackUserTypeModel {
  @JsonKey(name: "cust_grp_cd")
  String get code => throw _privateConstructorUsedError;
  @JsonKey(name: "cust_grp_desc")
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FeedbackUserTypeModelCopyWith<FeedbackUserTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FeedbackUserTypeModelCopyWith<$Res> {
  factory $FeedbackUserTypeModelCopyWith(FeedbackUserTypeModel value,
          $Res Function(FeedbackUserTypeModel) then) =
      _$FeedbackUserTypeModelCopyWithImpl<$Res, FeedbackUserTypeModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "cust_grp_cd") String code,
      @JsonKey(name: "cust_grp_desc") String name});
}

/// @nodoc
class _$FeedbackUserTypeModelCopyWithImpl<$Res,
        $Val extends FeedbackUserTypeModel>
    implements $FeedbackUserTypeModelCopyWith<$Res> {
  _$FeedbackUserTypeModelCopyWithImpl(this._value, this._then);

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
abstract class _$$FeedbackUserTypeModelImplCopyWith<$Res>
    implements $FeedbackUserTypeModelCopyWith<$Res> {
  factory _$$FeedbackUserTypeModelImplCopyWith(
          _$FeedbackUserTypeModelImpl value,
          $Res Function(_$FeedbackUserTypeModelImpl) then) =
      __$$FeedbackUserTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "cust_grp_cd") String code,
      @JsonKey(name: "cust_grp_desc") String name});
}

/// @nodoc
class __$$FeedbackUserTypeModelImplCopyWithImpl<$Res>
    extends _$FeedbackUserTypeModelCopyWithImpl<$Res,
        _$FeedbackUserTypeModelImpl>
    implements _$$FeedbackUserTypeModelImplCopyWith<$Res> {
  __$$FeedbackUserTypeModelImplCopyWithImpl(_$FeedbackUserTypeModelImpl _value,
      $Res Function(_$FeedbackUserTypeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
  }) {
    return _then(_$FeedbackUserTypeModelImpl(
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
class _$FeedbackUserTypeModelImpl implements _FeedbackUserTypeModel {
  const _$FeedbackUserTypeModelImpl(
      {@JsonKey(name: "cust_grp_cd") this.code = "",
      @JsonKey(name: "cust_grp_desc") this.name = ""});

  factory _$FeedbackUserTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FeedbackUserTypeModelImplFromJson(json);

  @override
  @JsonKey(name: "cust_grp_cd")
  final String code;
  @override
  @JsonKey(name: "cust_grp_desc")
  final String name;

  @override
  String toString() {
    return 'FeedbackUserTypeModel(code: $code, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FeedbackUserTypeModelImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, code, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FeedbackUserTypeModelImplCopyWith<_$FeedbackUserTypeModelImpl>
      get copyWith => __$$FeedbackUserTypeModelImplCopyWithImpl<
          _$FeedbackUserTypeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FeedbackUserTypeModelImplToJson(
      this,
    );
  }
}

abstract class _FeedbackUserTypeModel implements FeedbackUserTypeModel {
  const factory _FeedbackUserTypeModel(
          {@JsonKey(name: "cust_grp_cd") final String code,
          @JsonKey(name: "cust_grp_desc") final String name}) =
      _$FeedbackUserTypeModelImpl;

  factory _FeedbackUserTypeModel.fromJson(Map<String, dynamic> json) =
      _$FeedbackUserTypeModelImpl.fromJson;

  @override
  @JsonKey(name: "cust_grp_cd")
  String get code;
  @override
  @JsonKey(name: "cust_grp_desc")
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$FeedbackUserTypeModelImplCopyWith<_$FeedbackUserTypeModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
