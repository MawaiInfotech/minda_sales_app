// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_complain_progress_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AddComplainProgressState {
  AddComplainProgressModel get addComplainProgressModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        loading,
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        content,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)
        success,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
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
  $AddComplainProgressStateCopyWith<AddComplainProgressState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddComplainProgressStateCopyWith<$Res> {
  factory $AddComplainProgressStateCopyWith(AddComplainProgressState value,
          $Res Function(AddComplainProgressState) then) =
      _$AddComplainProgressStateCopyWithImpl<$Res, AddComplainProgressState>;
  @useResult
  $Res call({AddComplainProgressModel addComplainProgressModel});

  $AddComplainProgressModelCopyWith<$Res> get addComplainProgressModel;
}

/// @nodoc
class _$AddComplainProgressStateCopyWithImpl<$Res,
        $Val extends AddComplainProgressState>
    implements $AddComplainProgressStateCopyWith<$Res> {
  _$AddComplainProgressStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addComplainProgressModel = null,
  }) {
    return _then(_value.copyWith(
      addComplainProgressModel: null == addComplainProgressModel
          ? _value.addComplainProgressModel
          : addComplainProgressModel // ignore: cast_nullable_to_non_nullable
              as AddComplainProgressModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AddComplainProgressModelCopyWith<$Res> get addComplainProgressModel {
    return $AddComplainProgressModelCopyWith<$Res>(
        _value.addComplainProgressModel, (value) {
      return _then(_value.copyWith(addComplainProgressModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $AddComplainProgressStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AddComplainProgressModel addComplainProgressModel});

  @override
  $AddComplainProgressModelCopyWith<$Res> get addComplainProgressModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$AddComplainProgressStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addComplainProgressModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == addComplainProgressModel
          ? _value.addComplainProgressModel
          : addComplainProgressModel // ignore: cast_nullable_to_non_nullable
              as AddComplainProgressModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.addComplainProgressModel);

  @override
  final AddComplainProgressModel addComplainProgressModel;

  @override
  String toString() {
    return 'AddComplainProgressState.loading(addComplainProgressModel: $addComplainProgressModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(
                    other.addComplainProgressModel, addComplainProgressModel) ||
                other.addComplainProgressModel == addComplainProgressModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, addComplainProgressModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        loading,
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        content,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)
        success,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)
        failed,
  }) {
    return loading(addComplainProgressModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
        failed,
  }) {
    return loading?.call(addComplainProgressModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(addComplainProgressModel);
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

abstract class _Loading implements AddComplainProgressState {
  const factory _Loading(
      final AddComplainProgressModel addComplainProgressModel) = _$LoadingImpl;

  @override
  AddComplainProgressModel get addComplainProgressModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $AddComplainProgressStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AddComplainProgressModel addComplainProgressModel});

  @override
  $AddComplainProgressModelCopyWith<$Res> get addComplainProgressModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$AddComplainProgressStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addComplainProgressModel = null,
  }) {
    return _then(_$ContentImpl(
      null == addComplainProgressModel
          ? _value.addComplainProgressModel
          : addComplainProgressModel // ignore: cast_nullable_to_non_nullable
              as AddComplainProgressModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.addComplainProgressModel);

  @override
  final AddComplainProgressModel addComplainProgressModel;

  @override
  String toString() {
    return 'AddComplainProgressState.content(addComplainProgressModel: $addComplainProgressModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(
                    other.addComplainProgressModel, addComplainProgressModel) ||
                other.addComplainProgressModel == addComplainProgressModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, addComplainProgressModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        loading,
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        content,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)
        success,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)
        failed,
  }) {
    return content(addComplainProgressModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
        failed,
  }) {
    return content?.call(addComplainProgressModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(addComplainProgressModel);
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

abstract class _Content implements AddComplainProgressState {
  const factory _Content(
      final AddComplainProgressModel addComplainProgressModel) = _$ContentImpl;

  @override
  AddComplainProgressModel get addComplainProgressModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $AddComplainProgressStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {AddComplainProgressModel addComplainProgressModel, String? message});

  @override
  $AddComplainProgressModelCopyWith<$Res> get addComplainProgressModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$AddComplainProgressStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addComplainProgressModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == addComplainProgressModel
          ? _value.addComplainProgressModel
          : addComplainProgressModel // ignore: cast_nullable_to_non_nullable
              as AddComplainProgressModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.addComplainProgressModel, this.message);

  @override
  final AddComplainProgressModel addComplainProgressModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'AddComplainProgressState.success(addComplainProgressModel: $addComplainProgressModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(
                    other.addComplainProgressModel, addComplainProgressModel) ||
                other.addComplainProgressModel == addComplainProgressModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, addComplainProgressModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        loading,
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        content,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)
        success,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)
        failed,
  }) {
    return success(addComplainProgressModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
        failed,
  }) {
    return success?.call(addComplainProgressModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(addComplainProgressModel, message);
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

abstract class _Success implements AddComplainProgressState {
  const factory _Success(
      final AddComplainProgressModel addComplainProgressModel,
      final String? message) = _$SuccessImpl;

  @override
  AddComplainProgressModel get addComplainProgressModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $AddComplainProgressStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {AddComplainProgressModel addComplainProgressModel, String message});

  @override
  $AddComplainProgressModelCopyWith<$Res> get addComplainProgressModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$AddComplainProgressStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addComplainProgressModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == addComplainProgressModel
          ? _value.addComplainProgressModel
          : addComplainProgressModel // ignore: cast_nullable_to_non_nullable
              as AddComplainProgressModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.addComplainProgressModel, this.message);

  @override
  final AddComplainProgressModel addComplainProgressModel;
  @override
  final String message;

  @override
  String toString() {
    return 'AddComplainProgressState.failed(addComplainProgressModel: $addComplainProgressModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(
                    other.addComplainProgressModel, addComplainProgressModel) ||
                other.addComplainProgressModel == addComplainProgressModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, addComplainProgressModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        loading,
    required TResult Function(AddComplainProgressModel addComplainProgressModel)
        content,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)
        success,
    required TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)
        failed,
  }) {
    return failed(addComplainProgressModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult? Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult? Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
        failed,
  }) {
    return failed?.call(addComplainProgressModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        loading,
    TResult Function(AddComplainProgressModel addComplainProgressModel)?
        content,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String? message)?
        success,
    TResult Function(
            AddComplainProgressModel addComplainProgressModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(addComplainProgressModel, message);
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

abstract class _Failed implements AddComplainProgressState {
  const factory _Failed(final AddComplainProgressModel addComplainProgressModel,
      final String message) = _$FailedImpl;

  @override
  AddComplainProgressModel get addComplainProgressModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
