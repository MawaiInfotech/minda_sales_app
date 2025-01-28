// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'newsletter_year_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NewsletterYearModel _$NewsletterYearModelFromJson(Map<String, dynamic> json) {
  return _NewsletterYearModel.fromJson(json);
}

/// @nodoc
mixin _$NewsletterYearModel {
  List<int> get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NewsletterYearModelCopyWith<NewsletterYearModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewsletterYearModelCopyWith<$Res> {
  factory $NewsletterYearModelCopyWith(
          NewsletterYearModel value, $Res Function(NewsletterYearModel) then) =
      _$NewsletterYearModelCopyWithImpl<$Res, NewsletterYearModel>;
  @useResult
  $Res call({List<int> data});
}

/// @nodoc
class _$NewsletterYearModelCopyWithImpl<$Res, $Val extends NewsletterYearModel>
    implements $NewsletterYearModelCopyWith<$Res> {
  _$NewsletterYearModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NewsletterYearModelImplCopyWith<$Res>
    implements $NewsletterYearModelCopyWith<$Res> {
  factory _$$NewsletterYearModelImplCopyWith(_$NewsletterYearModelImpl value,
          $Res Function(_$NewsletterYearModelImpl) then) =
      __$$NewsletterYearModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<int> data});
}

/// @nodoc
class __$$NewsletterYearModelImplCopyWithImpl<$Res>
    extends _$NewsletterYearModelCopyWithImpl<$Res, _$NewsletterYearModelImpl>
    implements _$$NewsletterYearModelImplCopyWith<$Res> {
  __$$NewsletterYearModelImplCopyWithImpl(_$NewsletterYearModelImpl _value,
      $Res Function(_$NewsletterYearModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$NewsletterYearModelImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NewsletterYearModelImpl implements _NewsletterYearModel {
  const _$NewsletterYearModelImpl({final List<int> data = const <int>[]})
      : _data = data;

  factory _$NewsletterYearModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NewsletterYearModelImplFromJson(json);

  final List<int> _data;
  @override
  @JsonKey()
  List<int> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'NewsletterYearModel(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewsletterYearModelImpl &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewsletterYearModelImplCopyWith<_$NewsletterYearModelImpl> get copyWith =>
      __$$NewsletterYearModelImplCopyWithImpl<_$NewsletterYearModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NewsletterYearModelImplToJson(
      this,
    );
  }
}

abstract class _NewsletterYearModel implements NewsletterYearModel {
  const factory _NewsletterYearModel({final List<int> data}) =
      _$NewsletterYearModelImpl;

  factory _NewsletterYearModel.fromJson(Map<String, dynamic> json) =
      _$NewsletterYearModelImpl.fromJson;

  @override
  List<int> get data;
  @override
  @JsonKey(ignore: true)
  _$$NewsletterYearModelImplCopyWith<_$NewsletterYearModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
