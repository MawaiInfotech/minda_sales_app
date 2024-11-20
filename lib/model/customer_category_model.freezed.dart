// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_category_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CustomerCategoryModel _$CustomerCategoryModelFromJson(
    Map<String, dynamic> json) {
  return _CustomerCategoryModel.fromJson(json);
}

/// @nodoc
mixin _$CustomerCategoryModel {
  @JsonKey(name: "cust_grp_desc")
  String get cust_grp_desc => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CustomerCategoryModelCopyWith<CustomerCategoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerCategoryModelCopyWith<$Res> {
  factory $CustomerCategoryModelCopyWith(CustomerCategoryModel value,
          $Res Function(CustomerCategoryModel) then) =
      _$CustomerCategoryModelCopyWithImpl<$Res, CustomerCategoryModel>;
  @useResult
  $Res call({@JsonKey(name: "cust_grp_desc") String cust_grp_desc});
}

/// @nodoc
class _$CustomerCategoryModelCopyWithImpl<$Res,
        $Val extends CustomerCategoryModel>
    implements $CustomerCategoryModelCopyWith<$Res> {
  _$CustomerCategoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cust_grp_desc = null,
  }) {
    return _then(_value.copyWith(
      cust_grp_desc: null == cust_grp_desc
          ? _value.cust_grp_desc
          : cust_grp_desc // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomerCategoryModelImplCopyWith<$Res>
    implements $CustomerCategoryModelCopyWith<$Res> {
  factory _$$CustomerCategoryModelImplCopyWith(
          _$CustomerCategoryModelImpl value,
          $Res Function(_$CustomerCategoryModelImpl) then) =
      __$$CustomerCategoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: "cust_grp_desc") String cust_grp_desc});
}

/// @nodoc
class __$$CustomerCategoryModelImplCopyWithImpl<$Res>
    extends _$CustomerCategoryModelCopyWithImpl<$Res,
        _$CustomerCategoryModelImpl>
    implements _$$CustomerCategoryModelImplCopyWith<$Res> {
  __$$CustomerCategoryModelImplCopyWithImpl(_$CustomerCategoryModelImpl _value,
      $Res Function(_$CustomerCategoryModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cust_grp_desc = null,
  }) {
    return _then(_$CustomerCategoryModelImpl(
      cust_grp_desc: null == cust_grp_desc
          ? _value.cust_grp_desc
          : cust_grp_desc // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerCategoryModelImpl implements _CustomerCategoryModel {
  const _$CustomerCategoryModelImpl(
      {@JsonKey(name: "cust_grp_desc") this.cust_grp_desc = ""});

  factory _$CustomerCategoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerCategoryModelImplFromJson(json);

  @override
  @JsonKey(name: "cust_grp_desc")
  final String cust_grp_desc;

  @override
  String toString() {
    return 'CustomerCategoryModel(cust_grp_desc: $cust_grp_desc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerCategoryModelImpl &&
            (identical(other.cust_grp_desc, cust_grp_desc) ||
                other.cust_grp_desc == cust_grp_desc));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, cust_grp_desc);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerCategoryModelImplCopyWith<_$CustomerCategoryModelImpl>
      get copyWith => __$$CustomerCategoryModelImplCopyWithImpl<
          _$CustomerCategoryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerCategoryModelImplToJson(
      this,
    );
  }
}

abstract class _CustomerCategoryModel implements CustomerCategoryModel {
  const factory _CustomerCategoryModel(
          {@JsonKey(name: "cust_grp_desc") final String cust_grp_desc}) =
      _$CustomerCategoryModelImpl;

  factory _CustomerCategoryModel.fromJson(Map<String, dynamic> json) =
      _$CustomerCategoryModelImpl.fromJson;

  @override
  @JsonKey(name: "cust_grp_desc")
  String get cust_grp_desc;
  @override
  @JsonKey(ignore: true)
  _$$CustomerCategoryModelImplCopyWith<_$CustomerCategoryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
