// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_banner_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

VideoBannerModel _$VideoBannerModelFromJson(Map<String, dynamic> json) {
  return _VideoBannerModel.fromJson(json);
}

/// @nodoc
mixin _$VideoBannerModel {
  @JsonKey(name: "link")
  String get link => throw _privateConstructorUsedError;
  @JsonKey(name: "image_path")
  String get image_path => throw _privateConstructorUsedError;
  @JsonKey(name: "video_path")
  String get video_path => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VideoBannerModelCopyWith<VideoBannerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideoBannerModelCopyWith<$Res> {
  factory $VideoBannerModelCopyWith(
          VideoBannerModel value, $Res Function(VideoBannerModel) then) =
      _$VideoBannerModelCopyWithImpl<$Res, VideoBannerModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "link") String link,
      @JsonKey(name: "image_path") String image_path,
      @JsonKey(name: "video_path") String video_path});
}

/// @nodoc
class _$VideoBannerModelCopyWithImpl<$Res, $Val extends VideoBannerModel>
    implements $VideoBannerModelCopyWith<$Res> {
  _$VideoBannerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? link = null,
    Object? image_path = null,
    Object? video_path = null,
  }) {
    return _then(_value.copyWith(
      link: null == link
          ? _value.link
          : link // ignore: cast_nullable_to_non_nullable
              as String,
      image_path: null == image_path
          ? _value.image_path
          : image_path // ignore: cast_nullable_to_non_nullable
              as String,
      video_path: null == video_path
          ? _value.video_path
          : video_path // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VideoBannerModelImplCopyWith<$Res>
    implements $VideoBannerModelCopyWith<$Res> {
  factory _$$VideoBannerModelImplCopyWith(_$VideoBannerModelImpl value,
          $Res Function(_$VideoBannerModelImpl) then) =
      __$$VideoBannerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "link") String link,
      @JsonKey(name: "image_path") String image_path,
      @JsonKey(name: "video_path") String video_path});
}

/// @nodoc
class __$$VideoBannerModelImplCopyWithImpl<$Res>
    extends _$VideoBannerModelCopyWithImpl<$Res, _$VideoBannerModelImpl>
    implements _$$VideoBannerModelImplCopyWith<$Res> {
  __$$VideoBannerModelImplCopyWithImpl(_$VideoBannerModelImpl _value,
      $Res Function(_$VideoBannerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? link = null,
    Object? image_path = null,
    Object? video_path = null,
  }) {
    return _then(_$VideoBannerModelImpl(
      link: null == link
          ? _value.link
          : link // ignore: cast_nullable_to_non_nullable
              as String,
      image_path: null == image_path
          ? _value.image_path
          : image_path // ignore: cast_nullable_to_non_nullable
              as String,
      video_path: null == video_path
          ? _value.video_path
          : video_path // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VideoBannerModelImpl implements _VideoBannerModel {
  const _$VideoBannerModelImpl(
      {@JsonKey(name: "link") this.link = "",
      @JsonKey(name: "image_path") this.image_path = "",
      @JsonKey(name: "video_path") this.video_path = ""});

  factory _$VideoBannerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$VideoBannerModelImplFromJson(json);

  @override
  @JsonKey(name: "link")
  final String link;
  @override
  @JsonKey(name: "image_path")
  final String image_path;
  @override
  @JsonKey(name: "video_path")
  final String video_path;

  @override
  String toString() {
    return 'VideoBannerModel(link: $link, image_path: $image_path, video_path: $video_path)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideoBannerModelImpl &&
            (identical(other.link, link) || other.link == link) &&
            (identical(other.image_path, image_path) ||
                other.image_path == image_path) &&
            (identical(other.video_path, video_path) ||
                other.video_path == video_path));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, link, image_path, video_path);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VideoBannerModelImplCopyWith<_$VideoBannerModelImpl> get copyWith =>
      __$$VideoBannerModelImplCopyWithImpl<_$VideoBannerModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VideoBannerModelImplToJson(
      this,
    );
  }
}

abstract class _VideoBannerModel implements VideoBannerModel {
  const factory _VideoBannerModel(
          {@JsonKey(name: "link") final String link,
          @JsonKey(name: "image_path") final String image_path,
          @JsonKey(name: "video_path") final String video_path}) =
      _$VideoBannerModelImpl;

  factory _VideoBannerModel.fromJson(Map<String, dynamic> json) =
      _$VideoBannerModelImpl.fromJson;

  @override
  @JsonKey(name: "link")
  String get link;
  @override
  @JsonKey(name: "image_path")
  String get image_path;
  @override
  @JsonKey(name: "video_path")
  String get video_path;
  @override
  @JsonKey(ignore: true)
  _$$VideoBannerModelImplCopyWith<_$VideoBannerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
