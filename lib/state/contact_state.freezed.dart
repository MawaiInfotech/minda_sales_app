// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ContactState {
  ContactModel get contactModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ContactModel contactModel) loading,
    required TResult Function(ContactModel contactModel) content,
    required TResult Function(ContactModel contactModel) success,
    required TResult Function(ContactModel contactModel, String message) failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ContactModel contactModel)? loading,
    TResult? Function(ContactModel contactModel)? content,
    TResult? Function(ContactModel contactModel)? success,
    TResult? Function(ContactModel contactModel, String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ContactModel contactModel)? loading,
    TResult Function(ContactModel contactModel)? content,
    TResult Function(ContactModel contactModel)? success,
    TResult Function(ContactModel contactModel, String message)? failed,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ContactStateCopyWith<ContactState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContactStateCopyWith<$Res> {
  factory $ContactStateCopyWith(
          ContactState value, $Res Function(ContactState) then) =
      _$ContactStateCopyWithImpl<$Res, ContactState>;
  @useResult
  $Res call({ContactModel contactModel});

  $ContactModelCopyWith<$Res> get contactModel;
}

/// @nodoc
class _$ContactStateCopyWithImpl<$Res, $Val extends ContactState>
    implements $ContactStateCopyWith<$Res> {
  _$ContactStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contactModel = null,
  }) {
    return _then(_value.copyWith(
      contactModel: null == contactModel
          ? _value.contactModel
          : contactModel // ignore: cast_nullable_to_non_nullable
              as ContactModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ContactModelCopyWith<$Res> get contactModel {
    return $ContactModelCopyWith<$Res>(_value.contactModel, (value) {
      return _then(_value.copyWith(contactModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $ContactStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ContactModel contactModel});

  @override
  $ContactModelCopyWith<$Res> get contactModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$ContactStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contactModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == contactModel
          ? _value.contactModel
          : contactModel // ignore: cast_nullable_to_non_nullable
              as ContactModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.contactModel);

  @override
  final ContactModel contactModel;

  @override
  String toString() {
    return 'ContactState.loading(contactModel: $contactModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.contactModel, contactModel) ||
                other.contactModel == contactModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, contactModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ContactModel contactModel) loading,
    required TResult Function(ContactModel contactModel) content,
    required TResult Function(ContactModel contactModel) success,
    required TResult Function(ContactModel contactModel, String message) failed,
  }) {
    return loading(contactModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ContactModel contactModel)? loading,
    TResult? Function(ContactModel contactModel)? content,
    TResult? Function(ContactModel contactModel)? success,
    TResult? Function(ContactModel contactModel, String message)? failed,
  }) {
    return loading?.call(contactModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ContactModel contactModel)? loading,
    TResult Function(ContactModel contactModel)? content,
    TResult Function(ContactModel contactModel)? success,
    TResult Function(ContactModel contactModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(contactModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements ContactState {
  const factory _Loading(final ContactModel contactModel) = _$LoadingImpl;

  @override
  ContactModel get contactModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $ContactStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ContactModel contactModel});

  @override
  $ContactModelCopyWith<$Res> get contactModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ContactStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contactModel = null,
  }) {
    return _then(_$ContentImpl(
      null == contactModel
          ? _value.contactModel
          : contactModel // ignore: cast_nullable_to_non_nullable
              as ContactModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.contactModel);

  @override
  final ContactModel contactModel;

  @override
  String toString() {
    return 'ContactState.content(contactModel: $contactModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.contactModel, contactModel) ||
                other.contactModel == contactModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, contactModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ContactModel contactModel) loading,
    required TResult Function(ContactModel contactModel) content,
    required TResult Function(ContactModel contactModel) success,
    required TResult Function(ContactModel contactModel, String message) failed,
  }) {
    return content(contactModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ContactModel contactModel)? loading,
    TResult? Function(ContactModel contactModel)? content,
    TResult? Function(ContactModel contactModel)? success,
    TResult? Function(ContactModel contactModel, String message)? failed,
  }) {
    return content?.call(contactModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ContactModel contactModel)? loading,
    TResult Function(ContactModel contactModel)? content,
    TResult Function(ContactModel contactModel)? success,
    TResult Function(ContactModel contactModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(contactModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) {
    return content(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) {
    return content?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(this);
    }
    return orElse();
  }
}

abstract class _Content implements ContactState {
  const factory _Content(final ContactModel contactModel) = _$ContentImpl;

  @override
  ContactModel get contactModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $ContactStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ContactModel contactModel});

  @override
  $ContactModelCopyWith<$Res> get contactModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$ContactStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contactModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == contactModel
          ? _value.contactModel
          : contactModel // ignore: cast_nullable_to_non_nullable
              as ContactModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.contactModel);

  @override
  final ContactModel contactModel;

  @override
  String toString() {
    return 'ContactState.success(contactModel: $contactModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.contactModel, contactModel) ||
                other.contactModel == contactModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, contactModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ContactModel contactModel) loading,
    required TResult Function(ContactModel contactModel) content,
    required TResult Function(ContactModel contactModel) success,
    required TResult Function(ContactModel contactModel, String message) failed,
  }) {
    return success(contactModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ContactModel contactModel)? loading,
    TResult? Function(ContactModel contactModel)? content,
    TResult? Function(ContactModel contactModel)? success,
    TResult? Function(ContactModel contactModel, String message)? failed,
  }) {
    return success?.call(contactModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ContactModel contactModel)? loading,
    TResult Function(ContactModel contactModel)? content,
    TResult Function(ContactModel contactModel)? success,
    TResult Function(ContactModel contactModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(contactModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class _Success implements ContactState {
  const factory _Success(final ContactModel contactModel) = _$SuccessImpl;

  @override
  ContactModel get contactModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $ContactStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ContactModel contactModel, String message});

  @override
  $ContactModelCopyWith<$Res> get contactModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$ContactStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contactModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == contactModel
          ? _value.contactModel
          : contactModel // ignore: cast_nullable_to_non_nullable
              as ContactModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.contactModel, this.message);

  @override
  final ContactModel contactModel;
  @override
  final String message;

  @override
  String toString() {
    return 'ContactState.failed(contactModel: $contactModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.contactModel, contactModel) ||
                other.contactModel == contactModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, contactModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ContactModel contactModel) loading,
    required TResult Function(ContactModel contactModel) content,
    required TResult Function(ContactModel contactModel) success,
    required TResult Function(ContactModel contactModel, String message) failed,
  }) {
    return failed(contactModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ContactModel contactModel)? loading,
    TResult? Function(ContactModel contactModel)? content,
    TResult? Function(ContactModel contactModel)? success,
    TResult? Function(ContactModel contactModel, String message)? failed,
  }) {
    return failed?.call(contactModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ContactModel contactModel)? loading,
    TResult Function(ContactModel contactModel)? content,
    TResult Function(ContactModel contactModel)? success,
    TResult Function(ContactModel contactModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(contactModel, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) {
    return failed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) {
    return failed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(this);
    }
    return orElse();
  }
}

abstract class _Failed implements ContactState {
  const factory _Failed(final ContactModel contactModel, final String message) =
      _$FailedImpl;

  @override
  ContactModel get contactModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
