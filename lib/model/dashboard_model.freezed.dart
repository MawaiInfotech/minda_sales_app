// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DashboardModel _$DashboardModelFromJson(Map<String, dynamic> json) {
  return _DashboardModel.fromJson(json);
}

/// @nodoc
mixin _$DashboardModel {
  @JsonKey(name: "userstatus")
  String get userStatus => throw _privateConstructorUsedError;
  List<HomeDataModel> get data => throw _privateConstructorUsedError;
  List<BannerModel> get banner_data => throw _privateConstructorUsedError;
  List<VideoBannerModel> get videobanner => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DashboardModelCopyWith<DashboardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardModelCopyWith<$Res> {
  factory $DashboardModelCopyWith(
          DashboardModel value, $Res Function(DashboardModel) then) =
      _$DashboardModelCopyWithImpl<$Res, DashboardModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "userstatus") String userStatus,
      List<HomeDataModel> data,
      List<BannerModel> banner_data,
      List<VideoBannerModel> videobanner});
}

/// @nodoc
class _$DashboardModelCopyWithImpl<$Res, $Val extends DashboardModel>
    implements $DashboardModelCopyWith<$Res> {
  _$DashboardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userStatus = null,
    Object? data = null,
    Object? banner_data = null,
    Object? videobanner = null,
  }) {
    return _then(_value.copyWith(
      userStatus: null == userStatus
          ? _value.userStatus
          : userStatus // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<HomeDataModel>,
      banner_data: null == banner_data
          ? _value.banner_data
          : banner_data // ignore: cast_nullable_to_non_nullable
              as List<BannerModel>,
      videobanner: null == videobanner
          ? _value.videobanner
          : videobanner // ignore: cast_nullable_to_non_nullable
              as List<VideoBannerModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardModelImplCopyWith<$Res>
    implements $DashboardModelCopyWith<$Res> {
  factory _$$DashboardModelImplCopyWith(_$DashboardModelImpl value,
          $Res Function(_$DashboardModelImpl) then) =
      __$$DashboardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "userstatus") String userStatus,
      List<HomeDataModel> data,
      List<BannerModel> banner_data,
      List<VideoBannerModel> videobanner});
}

/// @nodoc
class __$$DashboardModelImplCopyWithImpl<$Res>
    extends _$DashboardModelCopyWithImpl<$Res, _$DashboardModelImpl>
    implements _$$DashboardModelImplCopyWith<$Res> {
  __$$DashboardModelImplCopyWithImpl(
      _$DashboardModelImpl _value, $Res Function(_$DashboardModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userStatus = null,
    Object? data = null,
    Object? banner_data = null,
    Object? videobanner = null,
  }) {
    return _then(_$DashboardModelImpl(
      userStatus: null == userStatus
          ? _value.userStatus
          : userStatus // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<HomeDataModel>,
      banner_data: null == banner_data
          ? _value._banner_data
          : banner_data // ignore: cast_nullable_to_non_nullable
              as List<BannerModel>,
      videobanner: null == videobanner
          ? _value._videobanner
          : videobanner // ignore: cast_nullable_to_non_nullable
              as List<VideoBannerModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardModelImpl implements _DashboardModel {
  const _$DashboardModelImpl(
      {@JsonKey(name: "userstatus") this.userStatus = "",
      final List<HomeDataModel> data = const <HomeDataModel>[],
      final List<BannerModel> banner_data = const <BannerModel>[],
      final List<VideoBannerModel> videobanner = const <VideoBannerModel>[]})
      : _data = data,
        _banner_data = banner_data,
        _videobanner = videobanner;

  factory _$DashboardModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardModelImplFromJson(json);

  @override
  @JsonKey(name: "userstatus")
  final String userStatus;
  final List<HomeDataModel> _data;
  @override
  @JsonKey()
  List<HomeDataModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  final List<BannerModel> _banner_data;
  @override
  @JsonKey()
  List<BannerModel> get banner_data {
    if (_banner_data is EqualUnmodifiableListView) return _banner_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_banner_data);
  }

  final List<VideoBannerModel> _videobanner;
  @override
  @JsonKey()
  List<VideoBannerModel> get videobanner {
    if (_videobanner is EqualUnmodifiableListView) return _videobanner;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_videobanner);
  }

  @override
  String toString() {
    return 'DashboardModel(userStatus: $userStatus, data: $data, banner_data: $banner_data, videobanner: $videobanner)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardModelImpl &&
            (identical(other.userStatus, userStatus) ||
                other.userStatus == userStatus) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            const DeepCollectionEquality()
                .equals(other._banner_data, _banner_data) &&
            const DeepCollectionEquality()
                .equals(other._videobanner, _videobanner));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userStatus,
      const DeepCollectionEquality().hash(_data),
      const DeepCollectionEquality().hash(_banner_data),
      const DeepCollectionEquality().hash(_videobanner));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardModelImplCopyWith<_$DashboardModelImpl> get copyWith =>
      __$$DashboardModelImplCopyWithImpl<_$DashboardModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardModelImplToJson(
      this,
    );
  }
}

abstract class _DashboardModel implements DashboardModel {
  const factory _DashboardModel(
      {@JsonKey(name: "userstatus") final String userStatus,
      final List<HomeDataModel> data,
      final List<BannerModel> banner_data,
      final List<VideoBannerModel> videobanner}) = _$DashboardModelImpl;

  factory _DashboardModel.fromJson(Map<String, dynamic> json) =
      _$DashboardModelImpl.fromJson;

  @override
  @JsonKey(name: "userstatus")
  String get userStatus;
  @override
  List<HomeDataModel> get data;
  @override
  List<BannerModel> get banner_data;
  @override
  List<VideoBannerModel> get videobanner;
  @override
  @JsonKey(ignore: true)
  _$$DashboardModelImplCopyWith<_$DashboardModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
