// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ledger_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LedgerModel _$LedgerModelFromJson(Map<String, dynamic> json) {
  return _LedgerModel.fromJson(json);
}

/// @nodoc
mixin _$LedgerModel {
  @JsonKey(name: "emp_code")
  String get empCode => throw _privateConstructorUsedError;
  @JsonKey(name: "emp_name")
  String get empName => throw _privateConstructorUsedError;
  @JsonKey(name: "file")
  String get file => throw _privateConstructorUsedError;
  @JsonKey(name: "user_id")
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: "user_name")
  String get userName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LedgerModelCopyWith<LedgerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LedgerModelCopyWith<$Res> {
  factory $LedgerModelCopyWith(
          LedgerModel value, $Res Function(LedgerModel) then) =
      _$LedgerModelCopyWithImpl<$Res, LedgerModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "emp_code") String empCode,
      @JsonKey(name: "emp_name") String empName,
      @JsonKey(name: "file") String file,
      @JsonKey(name: "user_id") String userId,
      @JsonKey(name: "user_name") String userName});
}

/// @nodoc
class _$LedgerModelCopyWithImpl<$Res, $Val extends LedgerModel>
    implements $LedgerModelCopyWith<$Res> {
  _$LedgerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? empCode = null,
    Object? empName = null,
    Object? file = null,
    Object? userId = null,
    Object? userName = null,
  }) {
    return _then(_value.copyWith(
      empCode: null == empCode
          ? _value.empCode
          : empCode // ignore: cast_nullable_to_non_nullable
              as String,
      empName: null == empName
          ? _value.empName
          : empName // ignore: cast_nullable_to_non_nullable
              as String,
      file: null == file
          ? _value.file
          : file // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LedgerModelImplCopyWith<$Res>
    implements $LedgerModelCopyWith<$Res> {
  factory _$$LedgerModelImplCopyWith(
          _$LedgerModelImpl value, $Res Function(_$LedgerModelImpl) then) =
      __$$LedgerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "emp_code") String empCode,
      @JsonKey(name: "emp_name") String empName,
      @JsonKey(name: "file") String file,
      @JsonKey(name: "user_id") String userId,
      @JsonKey(name: "user_name") String userName});
}

/// @nodoc
class __$$LedgerModelImplCopyWithImpl<$Res>
    extends _$LedgerModelCopyWithImpl<$Res, _$LedgerModelImpl>
    implements _$$LedgerModelImplCopyWith<$Res> {
  __$$LedgerModelImplCopyWithImpl(
      _$LedgerModelImpl _value, $Res Function(_$LedgerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? empCode = null,
    Object? empName = null,
    Object? file = null,
    Object? userId = null,
    Object? userName = null,
  }) {
    return _then(_$LedgerModelImpl(
      empCode: null == empCode
          ? _value.empCode
          : empCode // ignore: cast_nullable_to_non_nullable
              as String,
      empName: null == empName
          ? _value.empName
          : empName // ignore: cast_nullable_to_non_nullable
              as String,
      file: null == file
          ? _value.file
          : file // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LedgerModelImpl implements _LedgerModel {
  const _$LedgerModelImpl(
      {@JsonKey(name: "emp_code") this.empCode = "",
      @JsonKey(name: "emp_name") this.empName = "",
      @JsonKey(name: "file") this.file = "",
      @JsonKey(name: "user_id") this.userId = "",
      @JsonKey(name: "user_name") this.userName = ""});

  factory _$LedgerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LedgerModelImplFromJson(json);

  @override
  @JsonKey(name: "emp_code")
  final String empCode;
  @override
  @JsonKey(name: "emp_name")
  final String empName;
  @override
  @JsonKey(name: "file")
  final String file;
  @override
  @JsonKey(name: "user_id")
  final String userId;
  @override
  @JsonKey(name: "user_name")
  final String userName;

  @override
  String toString() {
    return 'LedgerModel(empCode: $empCode, empName: $empName, file: $file, userId: $userId, userName: $userName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LedgerModelImpl &&
            (identical(other.empCode, empCode) || other.empCode == empCode) &&
            (identical(other.empName, empName) || other.empName == empName) &&
            (identical(other.file, file) || other.file == file) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, empCode, empName, file, userId, userName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LedgerModelImplCopyWith<_$LedgerModelImpl> get copyWith =>
      __$$LedgerModelImplCopyWithImpl<_$LedgerModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LedgerModelImplToJson(
      this,
    );
  }
}

abstract class _LedgerModel implements LedgerModel {
  const factory _LedgerModel(
      {@JsonKey(name: "emp_code") final String empCode,
      @JsonKey(name: "emp_name") final String empName,
      @JsonKey(name: "file") final String file,
      @JsonKey(name: "user_id") final String userId,
      @JsonKey(name: "user_name") final String userName}) = _$LedgerModelImpl;

  factory _LedgerModel.fromJson(Map<String, dynamic> json) =
      _$LedgerModelImpl.fromJson;

  @override
  @JsonKey(name: "emp_code")
  String get empCode;
  @override
  @JsonKey(name: "emp_name")
  String get empName;
  @override
  @JsonKey(name: "file")
  String get file;
  @override
  @JsonKey(name: "user_id")
  String get userId;
  @override
  @JsonKey(name: "user_name")
  String get userName;
  @override
  @JsonKey(ignore: true)
  _$$LedgerModelImplCopyWith<_$LedgerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
