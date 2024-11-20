// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalogue_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CatalogueModel _$CatalogueModelFromJson(Map<String, dynamic> json) {
  return _CatalogueModel.fromJson(json);
}

/// @nodoc
mixin _$CatalogueModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "image")
  String get image => throw _privateConstructorUsedError;
  @JsonKey(name: "pdf")
  String get pdf => throw _privateConstructorUsedError;
  @JsonKey(name: "image_path")
  String get imagePath => throw _privateConstructorUsedError;
  @JsonKey(name: "pdf_path")
  String get pdfPath => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CatalogueModelCopyWith<CatalogueModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogueModelCopyWith<$Res> {
  factory $CatalogueModelCopyWith(
          CatalogueModel value, $Res Function(CatalogueModel) then) =
      _$CatalogueModelCopyWithImpl<$Res, CatalogueModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "image") String image,
      @JsonKey(name: "pdf") String pdf,
      @JsonKey(name: "image_path") String imagePath,
      @JsonKey(name: "pdf_path") String pdfPath});
}

/// @nodoc
class _$CatalogueModelCopyWithImpl<$Res, $Val extends CatalogueModel>
    implements $CatalogueModelCopyWith<$Res> {
  _$CatalogueModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? image = null,
    Object? pdf = null,
    Object? imagePath = null,
    Object? pdfPath = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
      pdf: null == pdf
          ? _value.pdf
          : pdf // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      pdfPath: null == pdfPath
          ? _value.pdfPath
          : pdfPath // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CatalogueModelImplCopyWith<$Res>
    implements $CatalogueModelCopyWith<$Res> {
  factory _$$CatalogueModelImplCopyWith(_$CatalogueModelImpl value,
          $Res Function(_$CatalogueModelImpl) then) =
      __$$CatalogueModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "image") String image,
      @JsonKey(name: "pdf") String pdf,
      @JsonKey(name: "image_path") String imagePath,
      @JsonKey(name: "pdf_path") String pdfPath});
}

/// @nodoc
class __$$CatalogueModelImplCopyWithImpl<$Res>
    extends _$CatalogueModelCopyWithImpl<$Res, _$CatalogueModelImpl>
    implements _$$CatalogueModelImplCopyWith<$Res> {
  __$$CatalogueModelImplCopyWithImpl(
      _$CatalogueModelImpl _value, $Res Function(_$CatalogueModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? image = null,
    Object? pdf = null,
    Object? imagePath = null,
    Object? pdfPath = null,
  }) {
    return _then(_$CatalogueModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
      pdf: null == pdf
          ? _value.pdf
          : pdf // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      pdfPath: null == pdfPath
          ? _value.pdfPath
          : pdfPath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogueModelImpl implements _CatalogueModel {
  const _$CatalogueModelImpl(
      {@JsonKey(name: "id") this.id = 0,
      @JsonKey(name: "name") this.name = "",
      @JsonKey(name: "image") this.image = "",
      @JsonKey(name: "pdf") this.pdf = "",
      @JsonKey(name: "image_path") this.imagePath = "",
      @JsonKey(name: "pdf_path") this.pdfPath = ""});

  factory _$CatalogueModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogueModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "image")
  final String image;
  @override
  @JsonKey(name: "pdf")
  final String pdf;
  @override
  @JsonKey(name: "image_path")
  final String imagePath;
  @override
  @JsonKey(name: "pdf_path")
  final String pdfPath;

  @override
  String toString() {
    return 'CatalogueModel(id: $id, name: $name, image: $image, pdf: $pdf, imagePath: $imagePath, pdfPath: $pdfPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogueModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.pdf, pdf) || other.pdf == pdf) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.pdfPath, pdfPath) || other.pdfPath == pdfPath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, image, pdf, imagePath, pdfPath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogueModelImplCopyWith<_$CatalogueModelImpl> get copyWith =>
      __$$CatalogueModelImplCopyWithImpl<_$CatalogueModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogueModelImplToJson(
      this,
    );
  }
}

abstract class _CatalogueModel implements CatalogueModel {
  const factory _CatalogueModel(
      {@JsonKey(name: "id") final int id,
      @JsonKey(name: "name") final String name,
      @JsonKey(name: "image") final String image,
      @JsonKey(name: "pdf") final String pdf,
      @JsonKey(name: "image_path") final String imagePath,
      @JsonKey(name: "pdf_path") final String pdfPath}) = _$CatalogueModelImpl;

  factory _CatalogueModel.fromJson(Map<String, dynamic> json) =
      _$CatalogueModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "image")
  String get image;
  @override
  @JsonKey(name: "pdf")
  String get pdf;
  @override
  @JsonKey(name: "image_path")
  String get imagePath;
  @override
  @JsonKey(name: "pdf_path")
  String get pdfPath;
  @override
  @JsonKey(ignore: true)
  _$$CatalogueModelImplCopyWith<_$CatalogueModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
