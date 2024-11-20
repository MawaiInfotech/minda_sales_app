// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_form.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LoginForm {
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  String get user_pass => throw _privateConstructorUsedError;
  bool get shouldRemember => throw _privateConstructorUsedError;
  Map<String, String?> get errors => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LoginFormCopyWith<LoginForm> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginFormCopyWith<$Res> {
  factory $LoginFormCopyWith(LoginForm value, $Res Function(LoginForm) then) =
      _$LoginFormCopyWithImpl<$Res, LoginForm>;
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      String user_pass,
      bool shouldRemember,
      Map<String, String?> errors});
}

/// @nodoc
class _$LoginFormCopyWithImpl<$Res, $Val extends LoginForm>
    implements $LoginFormCopyWith<$Res> {
  _$LoginFormCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? user_pass = null,
    Object? shouldRemember = null,
    Object? errors = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      user_pass: null == user_pass
          ? _value.user_pass
          : user_pass // ignore: cast_nullable_to_non_nullable
              as String,
      shouldRemember: null == shouldRemember
          ? _value.shouldRemember
          : shouldRemember // ignore: cast_nullable_to_non_nullable
              as bool,
      errors: null == errors
          ? _value.errors
          : errors // ignore: cast_nullable_to_non_nullable
              as Map<String, String?>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginFormImplCopyWith<$Res>
    implements $LoginFormCopyWith<$Res> {
  factory _$$LoginFormImplCopyWith(
          _$LoginFormImpl value, $Res Function(_$LoginFormImpl) then) =
      __$$LoginFormImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      String user_pass,
      bool shouldRemember,
      Map<String, String?> errors});
}

/// @nodoc
class __$$LoginFormImplCopyWithImpl<$Res>
    extends _$LoginFormCopyWithImpl<$Res, _$LoginFormImpl>
    implements _$$LoginFormImplCopyWith<$Res> {
  __$$LoginFormImplCopyWithImpl(
      _$LoginFormImpl _value, $Res Function(_$LoginFormImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? user_pass = null,
    Object? shouldRemember = null,
    Object? errors = null,
  }) {
    return _then(_$LoginFormImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      user_pass: null == user_pass
          ? _value.user_pass
          : user_pass // ignore: cast_nullable_to_non_nullable
              as String,
      shouldRemember: null == shouldRemember
          ? _value.shouldRemember
          : shouldRemember // ignore: cast_nullable_to_non_nullable
              as bool,
      errors: null == errors
          ? _value._errors
          : errors // ignore: cast_nullable_to_non_nullable
              as Map<String, String?>,
    ));
  }
}

/// @nodoc

class _$LoginFormImpl implements _LoginForm {
  const _$LoginFormImpl(
      {@JsonKey(name: 'user_id') this.userId = '',
      this.user_pass = '',
      this.shouldRemember = false,
      final Map<String, String?> errors = const {}})
      : _errors = errors;

  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey()
  final String user_pass;
  @override
  @JsonKey()
  final bool shouldRemember;
  final Map<String, String?> _errors;
  @override
  @JsonKey()
  Map<String, String?> get errors {
    if (_errors is EqualUnmodifiableMapView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_errors);
  }

  @override
  String toString() {
    return 'LoginForm(userId: $userId, user_pass: $user_pass, shouldRemember: $shouldRemember, errors: $errors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginFormImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.user_pass, user_pass) ||
                other.user_pass == user_pass) &&
            (identical(other.shouldRemember, shouldRemember) ||
                other.shouldRemember == shouldRemember) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, user_pass,
      shouldRemember, const DeepCollectionEquality().hash(_errors));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginFormImplCopyWith<_$LoginFormImpl> get copyWith =>
      __$$LoginFormImplCopyWithImpl<_$LoginFormImpl>(this, _$identity);
}

abstract class _LoginForm implements LoginForm {
  const factory _LoginForm(
      {@JsonKey(name: 'user_id') final String userId,
      final String user_pass,
      final bool shouldRemember,
      final Map<String, String?> errors}) = _$LoginFormImpl;

  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  String get user_pass;
  @override
  bool get shouldRemember;
  @override
  Map<String, String?> get errors;
  @override
  @JsonKey(ignore: true)
  _$$LoginFormImplCopyWith<_$LoginFormImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
