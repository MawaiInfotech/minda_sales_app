// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_order_pdf_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PendingOrderPdfState {
  PendingOrderPdfModel get pendingOrderPdfModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        loading,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        content,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        success,
    required TResult Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult? Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel, String message)?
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
  $PendingOrderPdfStateCopyWith<PendingOrderPdfState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PendingOrderPdfStateCopyWith<$Res> {
  factory $PendingOrderPdfStateCopyWith(PendingOrderPdfState value,
          $Res Function(PendingOrderPdfState) then) =
      _$PendingOrderPdfStateCopyWithImpl<$Res, PendingOrderPdfState>;
  @useResult
  $Res call({PendingOrderPdfModel pendingOrderPdfModel});

  $PendingOrderPdfModelCopyWith<$Res> get pendingOrderPdfModel;
}

/// @nodoc
class _$PendingOrderPdfStateCopyWithImpl<$Res,
        $Val extends PendingOrderPdfState>
    implements $PendingOrderPdfStateCopyWith<$Res> {
  _$PendingOrderPdfStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pendingOrderPdfModel = null,
  }) {
    return _then(_value.copyWith(
      pendingOrderPdfModel: null == pendingOrderPdfModel
          ? _value.pendingOrderPdfModel
          : pendingOrderPdfModel // ignore: cast_nullable_to_non_nullable
              as PendingOrderPdfModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PendingOrderPdfModelCopyWith<$Res> get pendingOrderPdfModel {
    return $PendingOrderPdfModelCopyWith<$Res>(_value.pendingOrderPdfModel,
        (value) {
      return _then(_value.copyWith(pendingOrderPdfModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $PendingOrderPdfStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PendingOrderPdfModel pendingOrderPdfModel});

  @override
  $PendingOrderPdfModelCopyWith<$Res> get pendingOrderPdfModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$PendingOrderPdfStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pendingOrderPdfModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == pendingOrderPdfModel
          ? _value.pendingOrderPdfModel
          : pendingOrderPdfModel // ignore: cast_nullable_to_non_nullable
              as PendingOrderPdfModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.pendingOrderPdfModel);

  @override
  final PendingOrderPdfModel pendingOrderPdfModel;

  @override
  String toString() {
    return 'PendingOrderPdfState.loading(pendingOrderPdfModel: $pendingOrderPdfModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.pendingOrderPdfModel, pendingOrderPdfModel) ||
                other.pendingOrderPdfModel == pendingOrderPdfModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pendingOrderPdfModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        loading,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        content,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        success,
    required TResult Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)
        failed,
  }) {
    return loading(pendingOrderPdfModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult? Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)?
        failed,
  }) {
    return loading?.call(pendingOrderPdfModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(pendingOrderPdfModel);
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

abstract class _Loading implements PendingOrderPdfState {
  const factory _Loading(final PendingOrderPdfModel pendingOrderPdfModel) =
      _$LoadingImpl;

  @override
  PendingOrderPdfModel get pendingOrderPdfModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $PendingOrderPdfStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PendingOrderPdfModel pendingOrderPdfModel});

  @override
  $PendingOrderPdfModelCopyWith<$Res> get pendingOrderPdfModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$PendingOrderPdfStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pendingOrderPdfModel = null,
  }) {
    return _then(_$ContentImpl(
      null == pendingOrderPdfModel
          ? _value.pendingOrderPdfModel
          : pendingOrderPdfModel // ignore: cast_nullable_to_non_nullable
              as PendingOrderPdfModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.pendingOrderPdfModel);

  @override
  final PendingOrderPdfModel pendingOrderPdfModel;

  @override
  String toString() {
    return 'PendingOrderPdfState.content(pendingOrderPdfModel: $pendingOrderPdfModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.pendingOrderPdfModel, pendingOrderPdfModel) ||
                other.pendingOrderPdfModel == pendingOrderPdfModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pendingOrderPdfModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        loading,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        content,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        success,
    required TResult Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)
        failed,
  }) {
    return content(pendingOrderPdfModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult? Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)?
        failed,
  }) {
    return content?.call(pendingOrderPdfModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(pendingOrderPdfModel);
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

abstract class _Content implements PendingOrderPdfState {
  const factory _Content(final PendingOrderPdfModel pendingOrderPdfModel) =
      _$ContentImpl;

  @override
  PendingOrderPdfModel get pendingOrderPdfModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $PendingOrderPdfStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PendingOrderPdfModel pendingOrderPdfModel});

  @override
  $PendingOrderPdfModelCopyWith<$Res> get pendingOrderPdfModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$PendingOrderPdfStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pendingOrderPdfModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == pendingOrderPdfModel
          ? _value.pendingOrderPdfModel
          : pendingOrderPdfModel // ignore: cast_nullable_to_non_nullable
              as PendingOrderPdfModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.pendingOrderPdfModel);

  @override
  final PendingOrderPdfModel pendingOrderPdfModel;

  @override
  String toString() {
    return 'PendingOrderPdfState.success(pendingOrderPdfModel: $pendingOrderPdfModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.pendingOrderPdfModel, pendingOrderPdfModel) ||
                other.pendingOrderPdfModel == pendingOrderPdfModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pendingOrderPdfModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        loading,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        content,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        success,
    required TResult Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)
        failed,
  }) {
    return success(pendingOrderPdfModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult? Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)?
        failed,
  }) {
    return success?.call(pendingOrderPdfModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(pendingOrderPdfModel);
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

abstract class _Success implements PendingOrderPdfState {
  const factory _Success(final PendingOrderPdfModel pendingOrderPdfModel) =
      _$SuccessImpl;

  @override
  PendingOrderPdfModel get pendingOrderPdfModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $PendingOrderPdfStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PendingOrderPdfModel pendingOrderPdfModel, String message});

  @override
  $PendingOrderPdfModelCopyWith<$Res> get pendingOrderPdfModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$PendingOrderPdfStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pendingOrderPdfModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == pendingOrderPdfModel
          ? _value.pendingOrderPdfModel
          : pendingOrderPdfModel // ignore: cast_nullable_to_non_nullable
              as PendingOrderPdfModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.pendingOrderPdfModel, this.message);

  @override
  final PendingOrderPdfModel pendingOrderPdfModel;
  @override
  final String message;

  @override
  String toString() {
    return 'PendingOrderPdfState.failed(pendingOrderPdfModel: $pendingOrderPdfModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.pendingOrderPdfModel, pendingOrderPdfModel) ||
                other.pendingOrderPdfModel == pendingOrderPdfModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pendingOrderPdfModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        loading,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        content,
    required TResult Function(PendingOrderPdfModel pendingOrderPdfModel)
        success,
    required TResult Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)
        failed,
  }) {
    return failed(pendingOrderPdfModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult? Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult? Function(
            PendingOrderPdfModel pendingOrderPdfModel, String message)?
        failed,
  }) {
    return failed?.call(pendingOrderPdfModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? loading,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? content,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel)? success,
    TResult Function(PendingOrderPdfModel pendingOrderPdfModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(pendingOrderPdfModel, message);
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

abstract class _Failed implements PendingOrderPdfState {
  const factory _Failed(final PendingOrderPdfModel pendingOrderPdfModel,
      final String message) = _$FailedImpl;

  @override
  PendingOrderPdfModel get pendingOrderPdfModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
