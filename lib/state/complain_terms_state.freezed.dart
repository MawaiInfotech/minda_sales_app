// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complain_terms_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ComplainTermsState {
  ComplainTermsModel get complainTermsModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ComplainTermsModel complainTermsModel) loading,
    required TResult Function(ComplainTermsModel complainTermsModel) content,
    required TResult Function(ComplainTermsModel complainTermsModel) success,
    required TResult Function(
            ComplainTermsModel complainTermsModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ComplainTermsModel complainTermsModel)? loading,
    TResult? Function(ComplainTermsModel complainTermsModel)? content,
    TResult? Function(ComplainTermsModel complainTermsModel)? success,
    TResult? Function(ComplainTermsModel complainTermsModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ComplainTermsModel complainTermsModel)? loading,
    TResult Function(ComplainTermsModel complainTermsModel)? content,
    TResult Function(ComplainTermsModel complainTermsModel)? success,
    TResult Function(ComplainTermsModel complainTermsModel, String message)?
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
  $ComplainTermsStateCopyWith<ComplainTermsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplainTermsStateCopyWith<$Res> {
  factory $ComplainTermsStateCopyWith(
          ComplainTermsState value, $Res Function(ComplainTermsState) then) =
      _$ComplainTermsStateCopyWithImpl<$Res, ComplainTermsState>;
  @useResult
  $Res call({ComplainTermsModel complainTermsModel});

  $ComplainTermsModelCopyWith<$Res> get complainTermsModel;
}

/// @nodoc
class _$ComplainTermsStateCopyWithImpl<$Res, $Val extends ComplainTermsState>
    implements $ComplainTermsStateCopyWith<$Res> {
  _$ComplainTermsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainTermsModel = null,
  }) {
    return _then(_value.copyWith(
      complainTermsModel: null == complainTermsModel
          ? _value.complainTermsModel
          : complainTermsModel // ignore: cast_nullable_to_non_nullable
              as ComplainTermsModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ComplainTermsModelCopyWith<$Res> get complainTermsModel {
    return $ComplainTermsModelCopyWith<$Res>(_value.complainTermsModel,
        (value) {
      return _then(_value.copyWith(complainTermsModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $ComplainTermsStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ComplainTermsModel complainTermsModel});

  @override
  $ComplainTermsModelCopyWith<$Res> get complainTermsModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$ComplainTermsStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainTermsModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == complainTermsModel
          ? _value.complainTermsModel
          : complainTermsModel // ignore: cast_nullable_to_non_nullable
              as ComplainTermsModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.complainTermsModel);

  @override
  final ComplainTermsModel complainTermsModel;

  @override
  String toString() {
    return 'ComplainTermsState.loading(complainTermsModel: $complainTermsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.complainTermsModel, complainTermsModel) ||
                other.complainTermsModel == complainTermsModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, complainTermsModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ComplainTermsModel complainTermsModel) loading,
    required TResult Function(ComplainTermsModel complainTermsModel) content,
    required TResult Function(ComplainTermsModel complainTermsModel) success,
    required TResult Function(
            ComplainTermsModel complainTermsModel, String message)
        failed,
  }) {
    return loading(complainTermsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ComplainTermsModel complainTermsModel)? loading,
    TResult? Function(ComplainTermsModel complainTermsModel)? content,
    TResult? Function(ComplainTermsModel complainTermsModel)? success,
    TResult? Function(ComplainTermsModel complainTermsModel, String message)?
        failed,
  }) {
    return loading?.call(complainTermsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ComplainTermsModel complainTermsModel)? loading,
    TResult Function(ComplainTermsModel complainTermsModel)? content,
    TResult Function(ComplainTermsModel complainTermsModel)? success,
    TResult Function(ComplainTermsModel complainTermsModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(complainTermsModel);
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

abstract class _Loading implements ComplainTermsState {
  const factory _Loading(final ComplainTermsModel complainTermsModel) =
      _$LoadingImpl;

  @override
  ComplainTermsModel get complainTermsModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $ComplainTermsStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ComplainTermsModel complainTermsModel});

  @override
  $ComplainTermsModelCopyWith<$Res> get complainTermsModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ComplainTermsStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainTermsModel = null,
  }) {
    return _then(_$ContentImpl(
      null == complainTermsModel
          ? _value.complainTermsModel
          : complainTermsModel // ignore: cast_nullable_to_non_nullable
              as ComplainTermsModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.complainTermsModel);

  @override
  final ComplainTermsModel complainTermsModel;

  @override
  String toString() {
    return 'ComplainTermsState.content(complainTermsModel: $complainTermsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.complainTermsModel, complainTermsModel) ||
                other.complainTermsModel == complainTermsModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, complainTermsModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ComplainTermsModel complainTermsModel) loading,
    required TResult Function(ComplainTermsModel complainTermsModel) content,
    required TResult Function(ComplainTermsModel complainTermsModel) success,
    required TResult Function(
            ComplainTermsModel complainTermsModel, String message)
        failed,
  }) {
    return content(complainTermsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ComplainTermsModel complainTermsModel)? loading,
    TResult? Function(ComplainTermsModel complainTermsModel)? content,
    TResult? Function(ComplainTermsModel complainTermsModel)? success,
    TResult? Function(ComplainTermsModel complainTermsModel, String message)?
        failed,
  }) {
    return content?.call(complainTermsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ComplainTermsModel complainTermsModel)? loading,
    TResult Function(ComplainTermsModel complainTermsModel)? content,
    TResult Function(ComplainTermsModel complainTermsModel)? success,
    TResult Function(ComplainTermsModel complainTermsModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(complainTermsModel);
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

abstract class _Content implements ComplainTermsState {
  const factory _Content(final ComplainTermsModel complainTermsModel) =
      _$ContentImpl;

  @override
  ComplainTermsModel get complainTermsModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $ComplainTermsStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ComplainTermsModel complainTermsModel});

  @override
  $ComplainTermsModelCopyWith<$Res> get complainTermsModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$ComplainTermsStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainTermsModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == complainTermsModel
          ? _value.complainTermsModel
          : complainTermsModel // ignore: cast_nullable_to_non_nullable
              as ComplainTermsModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.complainTermsModel);

  @override
  final ComplainTermsModel complainTermsModel;

  @override
  String toString() {
    return 'ComplainTermsState.success(complainTermsModel: $complainTermsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.complainTermsModel, complainTermsModel) ||
                other.complainTermsModel == complainTermsModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, complainTermsModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ComplainTermsModel complainTermsModel) loading,
    required TResult Function(ComplainTermsModel complainTermsModel) content,
    required TResult Function(ComplainTermsModel complainTermsModel) success,
    required TResult Function(
            ComplainTermsModel complainTermsModel, String message)
        failed,
  }) {
    return success(complainTermsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ComplainTermsModel complainTermsModel)? loading,
    TResult? Function(ComplainTermsModel complainTermsModel)? content,
    TResult? Function(ComplainTermsModel complainTermsModel)? success,
    TResult? Function(ComplainTermsModel complainTermsModel, String message)?
        failed,
  }) {
    return success?.call(complainTermsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ComplainTermsModel complainTermsModel)? loading,
    TResult Function(ComplainTermsModel complainTermsModel)? content,
    TResult Function(ComplainTermsModel complainTermsModel)? success,
    TResult Function(ComplainTermsModel complainTermsModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(complainTermsModel);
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

abstract class _Success implements ComplainTermsState {
  const factory _Success(final ComplainTermsModel complainTermsModel) =
      _$SuccessImpl;

  @override
  ComplainTermsModel get complainTermsModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $ComplainTermsStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ComplainTermsModel complainTermsModel, String message});

  @override
  $ComplainTermsModelCopyWith<$Res> get complainTermsModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$ComplainTermsStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainTermsModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == complainTermsModel
          ? _value.complainTermsModel
          : complainTermsModel // ignore: cast_nullable_to_non_nullable
              as ComplainTermsModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.complainTermsModel, this.message);

  @override
  final ComplainTermsModel complainTermsModel;
  @override
  final String message;

  @override
  String toString() {
    return 'ComplainTermsState.failed(complainTermsModel: $complainTermsModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.complainTermsModel, complainTermsModel) ||
                other.complainTermsModel == complainTermsModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, complainTermsModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ComplainTermsModel complainTermsModel) loading,
    required TResult Function(ComplainTermsModel complainTermsModel) content,
    required TResult Function(ComplainTermsModel complainTermsModel) success,
    required TResult Function(
            ComplainTermsModel complainTermsModel, String message)
        failed,
  }) {
    return failed(complainTermsModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ComplainTermsModel complainTermsModel)? loading,
    TResult? Function(ComplainTermsModel complainTermsModel)? content,
    TResult? Function(ComplainTermsModel complainTermsModel)? success,
    TResult? Function(ComplainTermsModel complainTermsModel, String message)?
        failed,
  }) {
    return failed?.call(complainTermsModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ComplainTermsModel complainTermsModel)? loading,
    TResult Function(ComplainTermsModel complainTermsModel)? content,
    TResult Function(ComplainTermsModel complainTermsModel)? success,
    TResult Function(ComplainTermsModel complainTermsModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(complainTermsModel, message);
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

abstract class _Failed implements ComplainTermsState {
  const factory _Failed(
          final ComplainTermsModel complainTermsModel, final String message) =
      _$FailedImpl;

  @override
  ComplainTermsModel get complainTermsModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
