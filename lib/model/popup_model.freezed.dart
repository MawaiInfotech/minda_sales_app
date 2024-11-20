// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'popup_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PopUpModel _$PopUpModelFromJson(Map<String, dynamic> json) {
  return _PopUpModel.fromJson(json);
}

/// @nodoc
mixin _$PopUpModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "image")
  String get image => throw _privateConstructorUsedError;
  @JsonKey(name: "part_no")
  String get partNo => throw _privateConstructorUsedError;
  @JsonKey(name: "type")
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: "image_path")
  String get imagePath => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PopUpModelCopyWith<PopUpModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PopUpModelCopyWith<$Res> {
  factory $PopUpModelCopyWith(
          PopUpModel value, $Res Function(PopUpModel) then) =
      _$PopUpModelCopyWithImpl<$Res, PopUpModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "image") String image,
      @JsonKey(name: "part_no") String partNo,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "image_path") String imagePath});
}

/// @nodoc
class _$PopUpModelCopyWithImpl<$Res, $Val extends PopUpModel>
    implements $PopUpModelCopyWith<$Res> {
  _$PopUpModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? image = null,
    Object? partNo = null,
    Object? type = null,
    Object? imagePath = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
      partNo: null == partNo
          ? _value.partNo
          : partNo // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PopUpModelImplCopyWith<$Res>
    implements $PopUpModelCopyWith<$Res> {
  factory _$$PopUpModelImplCopyWith(
          _$PopUpModelImpl value, $Res Function(_$PopUpModelImpl) then) =
      __$$PopUpModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "image") String image,
      @JsonKey(name: "part_no") String partNo,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "image_path") String imagePath});
}

/// @nodoc
class __$$PopUpModelImplCopyWithImpl<$Res>
    extends _$PopUpModelCopyWithImpl<$Res, _$PopUpModelImpl>
    implements _$$PopUpModelImplCopyWith<$Res> {
  __$$PopUpModelImplCopyWithImpl(
      _$PopUpModelImpl _value, $Res Function(_$PopUpModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? image = null,
    Object? partNo = null,
    Object? type = null,
    Object? imagePath = null,
  }) {
    return _then(_$PopUpModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
      partNo: null == partNo
          ? _value.partNo
          : partNo // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PopUpModelImpl implements _PopUpModel {
  const _$PopUpModelImpl(
      {@JsonKey(name: "id") this.id = 0,
      @JsonKey(name: "image") this.image = '',
      @JsonKey(name: "part_no") this.partNo = '',
      @JsonKey(name: "type") this.type = '',
      @JsonKey(name: "image_path") this.imagePath = ''});

  factory _$PopUpModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PopUpModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "image")
  final String image;
  @override
  @JsonKey(name: "part_no")
  final String partNo;
  @override
  @JsonKey(name: "type")
  final String type;
  @override
  @JsonKey(name: "image_path")
  final String imagePath;

  @override
  String toString() {
    return 'PopUpModel(id: $id, image: $image, partNo: $partNo, type: $type, imagePath: $imagePath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PopUpModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.partNo, partNo) || other.partNo == partNo) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, image, partNo, type, imagePath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PopUpModelImplCopyWith<_$PopUpModelImpl> get copyWith =>
      __$$PopUpModelImplCopyWithImpl<_$PopUpModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PopUpModelImplToJson(
      this,
    );
  }
}

abstract class _PopUpModel implements PopUpModel {
  const factory _PopUpModel(
      {@JsonKey(name: "id") final int id,
      @JsonKey(name: "image") final String image,
      @JsonKey(name: "part_no") final String partNo,
      @JsonKey(name: "type") final String type,
      @JsonKey(name: "image_path") final String imagePath}) = _$PopUpModelImpl;

  factory _PopUpModel.fromJson(Map<String, dynamic> json) =
      _$PopUpModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "image")
  String get image;
  @override
  @JsonKey(name: "part_no")
  String get partNo;
  @override
  @JsonKey(name: "type")
  String get type;
  @override
  @JsonKey(name: "image_path")
  String get imagePath;
  @override
  @JsonKey(ignore: true)
  _$$PopUpModelImplCopyWith<_$PopUpModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
