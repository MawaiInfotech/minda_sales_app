// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'popup_media_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PopupMediaModel _$PopupMediaModelFromJson(Map<String, dynamic> json) {
  return _PopupMediaModel.fromJson(json);
}

/// @nodoc
mixin _$PopupMediaModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "prod_id")
  String get prod_id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "type")
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: "media")
  String get media => throw _privateConstructorUsedError;
  @JsonKey(name: "vid_type")
  String get vidType => throw _privateConstructorUsedError;
  @JsonKey(name: "image_path")
  String get image_path => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PopupMediaModelCopyWith<PopupMediaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PopupMediaModelCopyWith<$Res> {
  factory $PopupMediaModelCopyWith(
          PopupMediaModel value, $Res Function(PopupMediaModel) then) =
      _$PopupMediaModelCopyWithImpl<$Res, PopupMediaModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "prod_id") String prod_id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "media") String media,
      @JsonKey(name: "vid_type") String vidType,
      @JsonKey(name: "image_path") String image_path});
}

/// @nodoc
class _$PopupMediaModelCopyWithImpl<$Res, $Val extends PopupMediaModel>
    implements $PopupMediaModelCopyWith<$Res> {
  _$PopupMediaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? prod_id = null,
    Object? name = null,
    Object? type = null,
    Object? media = null,
    Object? vidType = null,
    Object? image_path = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      prod_id: null == prod_id
          ? _value.prod_id
          : prod_id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      media: null == media
          ? _value.media
          : media // ignore: cast_nullable_to_non_nullable
              as String,
      vidType: null == vidType
          ? _value.vidType
          : vidType // ignore: cast_nullable_to_non_nullable
              as String,
      image_path: null == image_path
          ? _value.image_path
          : image_path // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PopupMediaModelImplCopyWith<$Res>
    implements $PopupMediaModelCopyWith<$Res> {
  factory _$$PopupMediaModelImplCopyWith(_$PopupMediaModelImpl value,
          $Res Function(_$PopupMediaModelImpl) then) =
      __$$PopupMediaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "prod_id") String prod_id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "media") String media,
      @JsonKey(name: "vid_type") String vidType,
      @JsonKey(name: "image_path") String image_path});
}

/// @nodoc
class __$$PopupMediaModelImplCopyWithImpl<$Res>
    extends _$PopupMediaModelCopyWithImpl<$Res, _$PopupMediaModelImpl>
    implements _$$PopupMediaModelImplCopyWith<$Res> {
  __$$PopupMediaModelImplCopyWithImpl(
      _$PopupMediaModelImpl _value, $Res Function(_$PopupMediaModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? prod_id = null,
    Object? name = null,
    Object? type = null,
    Object? media = null,
    Object? vidType = null,
    Object? image_path = null,
  }) {
    return _then(_$PopupMediaModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      prod_id: null == prod_id
          ? _value.prod_id
          : prod_id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      media: null == media
          ? _value.media
          : media // ignore: cast_nullable_to_non_nullable
              as String,
      vidType: null == vidType
          ? _value.vidType
          : vidType // ignore: cast_nullable_to_non_nullable
              as String,
      image_path: null == image_path
          ? _value.image_path
          : image_path // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PopupMediaModelImpl implements _PopupMediaModel {
  const _$PopupMediaModelImpl(
      {@JsonKey(name: "id") this.id = 0,
      @JsonKey(name: "prod_id") this.prod_id = "",
      @JsonKey(name: "name") this.name = "",
      @JsonKey(name: "type") this.type = "",
      @JsonKey(name: "media") this.media = "",
      @JsonKey(name: "vid_type") this.vidType = "",
      @JsonKey(name: "image_path") this.image_path = ""});

  factory _$PopupMediaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PopupMediaModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "prod_id")
  final String prod_id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "type")
  final String type;
  @override
  @JsonKey(name: "media")
  final String media;
  @override
  @JsonKey(name: "vid_type")
  final String vidType;
  @override
  @JsonKey(name: "image_path")
  final String image_path;

  @override
  String toString() {
    return 'PopupMediaModel(id: $id, prod_id: $prod_id, name: $name, type: $type, media: $media, vidType: $vidType, image_path: $image_path)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PopupMediaModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.prod_id, prod_id) || other.prod_id == prod_id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.media, media) || other.media == media) &&
            (identical(other.vidType, vidType) || other.vidType == vidType) &&
            (identical(other.image_path, image_path) ||
                other.image_path == image_path));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, prod_id, name, type, media, vidType, image_path);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PopupMediaModelImplCopyWith<_$PopupMediaModelImpl> get copyWith =>
      __$$PopupMediaModelImplCopyWithImpl<_$PopupMediaModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PopupMediaModelImplToJson(
      this,
    );
  }
}

abstract class _PopupMediaModel implements PopupMediaModel {
  const factory _PopupMediaModel(
          {@JsonKey(name: "id") final int id,
          @JsonKey(name: "prod_id") final String prod_id,
          @JsonKey(name: "name") final String name,
          @JsonKey(name: "type") final String type,
          @JsonKey(name: "media") final String media,
          @JsonKey(name: "vid_type") final String vidType,
          @JsonKey(name: "image_path") final String image_path}) =
      _$PopupMediaModelImpl;

  factory _PopupMediaModel.fromJson(Map<String, dynamic> json) =
      _$PopupMediaModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "prod_id")
  String get prod_id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "type")
  String get type;
  @override
  @JsonKey(name: "media")
  String get media;
  @override
  @JsonKey(name: "vid_type")
  String get vidType;
  @override
  @JsonKey(name: "image_path")
  String get image_path;
  @override
  @JsonKey(ignore: true)
  _$$PopupMediaModelImplCopyWith<_$PopupMediaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
