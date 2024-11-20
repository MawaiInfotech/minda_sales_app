// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_complain_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SubmitComplainState {
  SubmitComplainModel get submitComplainModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitComplainModel submitComplainModel) loading,
    required TResult Function(SubmitComplainModel submitComplainModel) content,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String? message)
        success,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitComplainModel submitComplainModel)? loading,
    TResult? Function(SubmitComplainModel submitComplainModel)? content,
    TResult? Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult? Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitComplainModel submitComplainModel)? loading,
    TResult Function(SubmitComplainModel submitComplainModel)? content,
    TResult Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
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
  $SubmitComplainStateCopyWith<SubmitComplainState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmitComplainStateCopyWith<$Res> {
  factory $SubmitComplainStateCopyWith(
          SubmitComplainState value, $Res Function(SubmitComplainState) then) =
      _$SubmitComplainStateCopyWithImpl<$Res, SubmitComplainState>;
  @useResult
  $Res call({SubmitComplainModel submitComplainModel});

  $SubmitComplainModelCopyWith<$Res> get submitComplainModel;
}

/// @nodoc
class _$SubmitComplainStateCopyWithImpl<$Res, $Val extends SubmitComplainState>
    implements $SubmitComplainStateCopyWith<$Res> {
  _$SubmitComplainStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitComplainModel = null,
  }) {
    return _then(_value.copyWith(
      submitComplainModel: null == submitComplainModel
          ? _value.submitComplainModel
          : submitComplainModel // ignore: cast_nullable_to_non_nullable
              as SubmitComplainModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SubmitComplainModelCopyWith<$Res> get submitComplainModel {
    return $SubmitComplainModelCopyWith<$Res>(_value.submitComplainModel,
        (value) {
      return _then(_value.copyWith(submitComplainModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $SubmitComplainStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SubmitComplainModel submitComplainModel});

  @override
  $SubmitComplainModelCopyWith<$Res> get submitComplainModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$SubmitComplainStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitComplainModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == submitComplainModel
          ? _value.submitComplainModel
          : submitComplainModel // ignore: cast_nullable_to_non_nullable
              as SubmitComplainModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.submitComplainModel);

  @override
  final SubmitComplainModel submitComplainModel;

  @override
  String toString() {
    return 'SubmitComplainState.loading(submitComplainModel: $submitComplainModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.submitComplainModel, submitComplainModel) ||
                other.submitComplainModel == submitComplainModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, submitComplainModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitComplainModel submitComplainModel) loading,
    required TResult Function(SubmitComplainModel submitComplainModel) content,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String? message)
        success,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String message)
        failed,
  }) {
    return loading(submitComplainModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitComplainModel submitComplainModel)? loading,
    TResult? Function(SubmitComplainModel submitComplainModel)? content,
    TResult? Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult? Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
  }) {
    return loading?.call(submitComplainModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitComplainModel submitComplainModel)? loading,
    TResult Function(SubmitComplainModel submitComplainModel)? content,
    TResult Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(submitComplainModel);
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

abstract class _Loading implements SubmitComplainState {
  const factory _Loading(final SubmitComplainModel submitComplainModel) =
      _$LoadingImpl;

  @override
  SubmitComplainModel get submitComplainModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $SubmitComplainStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SubmitComplainModel submitComplainModel});

  @override
  $SubmitComplainModelCopyWith<$Res> get submitComplainModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$SubmitComplainStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitComplainModel = null,
  }) {
    return _then(_$ContentImpl(
      null == submitComplainModel
          ? _value.submitComplainModel
          : submitComplainModel // ignore: cast_nullable_to_non_nullable
              as SubmitComplainModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.submitComplainModel);

  @override
  final SubmitComplainModel submitComplainModel;

  @override
  String toString() {
    return 'SubmitComplainState.content(submitComplainModel: $submitComplainModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.submitComplainModel, submitComplainModel) ||
                other.submitComplainModel == submitComplainModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, submitComplainModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitComplainModel submitComplainModel) loading,
    required TResult Function(SubmitComplainModel submitComplainModel) content,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String? message)
        success,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String message)
        failed,
  }) {
    return content(submitComplainModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitComplainModel submitComplainModel)? loading,
    TResult? Function(SubmitComplainModel submitComplainModel)? content,
    TResult? Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult? Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
  }) {
    return content?.call(submitComplainModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitComplainModel submitComplainModel)? loading,
    TResult Function(SubmitComplainModel submitComplainModel)? content,
    TResult Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(submitComplainModel);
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

abstract class _Content implements SubmitComplainState {
  const factory _Content(final SubmitComplainModel submitComplainModel) =
      _$ContentImpl;

  @override
  SubmitComplainModel get submitComplainModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $SubmitComplainStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SubmitComplainModel submitComplainModel, String? message});

  @override
  $SubmitComplainModelCopyWith<$Res> get submitComplainModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$SubmitComplainStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitComplainModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == submitComplainModel
          ? _value.submitComplainModel
          : submitComplainModel // ignore: cast_nullable_to_non_nullable
              as SubmitComplainModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.submitComplainModel, this.message);

  @override
  final SubmitComplainModel submitComplainModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'SubmitComplainState.success(submitComplainModel: $submitComplainModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.submitComplainModel, submitComplainModel) ||
                other.submitComplainModel == submitComplainModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, submitComplainModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitComplainModel submitComplainModel) loading,
    required TResult Function(SubmitComplainModel submitComplainModel) content,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String? message)
        success,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String message)
        failed,
  }) {
    return success(submitComplainModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitComplainModel submitComplainModel)? loading,
    TResult? Function(SubmitComplainModel submitComplainModel)? content,
    TResult? Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult? Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
  }) {
    return success?.call(submitComplainModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitComplainModel submitComplainModel)? loading,
    TResult Function(SubmitComplainModel submitComplainModel)? content,
    TResult Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(submitComplainModel, message);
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

abstract class _Success implements SubmitComplainState {
  const factory _Success(final SubmitComplainModel submitComplainModel,
      final String? message) = _$SuccessImpl;

  @override
  SubmitComplainModel get submitComplainModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $SubmitComplainStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SubmitComplainModel submitComplainModel, String message});

  @override
  $SubmitComplainModelCopyWith<$Res> get submitComplainModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$SubmitComplainStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitComplainModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == submitComplainModel
          ? _value.submitComplainModel
          : submitComplainModel // ignore: cast_nullable_to_non_nullable
              as SubmitComplainModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.submitComplainModel, this.message);

  @override
  final SubmitComplainModel submitComplainModel;
  @override
  final String message;

  @override
  String toString() {
    return 'SubmitComplainState.failed(submitComplainModel: $submitComplainModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.submitComplainModel, submitComplainModel) ||
                other.submitComplainModel == submitComplainModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, submitComplainModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitComplainModel submitComplainModel) loading,
    required TResult Function(SubmitComplainModel submitComplainModel) content,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String? message)
        success,
    required TResult Function(
            SubmitComplainModel submitComplainModel, String message)
        failed,
  }) {
    return failed(submitComplainModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitComplainModel submitComplainModel)? loading,
    TResult? Function(SubmitComplainModel submitComplainModel)? content,
    TResult? Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult? Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
  }) {
    return failed?.call(submitComplainModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitComplainModel submitComplainModel)? loading,
    TResult Function(SubmitComplainModel submitComplainModel)? content,
    TResult Function(SubmitComplainModel submitComplainModel, String? message)?
        success,
    TResult Function(SubmitComplainModel submitComplainModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(submitComplainModel, message);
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

abstract class _Failed implements SubmitComplainState {
  const factory _Failed(
          final SubmitComplainModel submitComplainModel, final String message) =
      _$FailedImpl;

  @override
  SubmitComplainModel get submitComplainModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
