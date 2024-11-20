// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_market_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AddMarketState {
  AddMarketModel get addMarketModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddMarketModel addMarketModel) loading,
    required TResult Function(AddMarketModel addMarketModel) content,
    required TResult Function(AddMarketModel addMarketModel, String? message)
        success,
    required TResult Function(AddMarketModel addMarketModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddMarketModel addMarketModel)? loading,
    TResult? Function(AddMarketModel addMarketModel)? content,
    TResult? Function(AddMarketModel addMarketModel, String? message)? success,
    TResult? Function(AddMarketModel addMarketModel, String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddMarketModel addMarketModel)? loading,
    TResult Function(AddMarketModel addMarketModel)? content,
    TResult Function(AddMarketModel addMarketModel, String? message)? success,
    TResult Function(AddMarketModel addMarketModel, String message)? failed,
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
  $AddMarketStateCopyWith<AddMarketState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddMarketStateCopyWith<$Res> {
  factory $AddMarketStateCopyWith(
          AddMarketState value, $Res Function(AddMarketState) then) =
      _$AddMarketStateCopyWithImpl<$Res, AddMarketState>;
  @useResult
  $Res call({AddMarketModel addMarketModel});

  $AddMarketModelCopyWith<$Res> get addMarketModel;
}

/// @nodoc
class _$AddMarketStateCopyWithImpl<$Res, $Val extends AddMarketState>
    implements $AddMarketStateCopyWith<$Res> {
  _$AddMarketStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addMarketModel = null,
  }) {
    return _then(_value.copyWith(
      addMarketModel: null == addMarketModel
          ? _value.addMarketModel
          : addMarketModel // ignore: cast_nullable_to_non_nullable
              as AddMarketModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AddMarketModelCopyWith<$Res> get addMarketModel {
    return $AddMarketModelCopyWith<$Res>(_value.addMarketModel, (value) {
      return _then(_value.copyWith(addMarketModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $AddMarketStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AddMarketModel addMarketModel});

  @override
  $AddMarketModelCopyWith<$Res> get addMarketModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$AddMarketStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addMarketModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == addMarketModel
          ? _value.addMarketModel
          : addMarketModel // ignore: cast_nullable_to_non_nullable
              as AddMarketModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.addMarketModel);

  @override
  final AddMarketModel addMarketModel;

  @override
  String toString() {
    return 'AddMarketState.loading(addMarketModel: $addMarketModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.addMarketModel, addMarketModel) ||
                other.addMarketModel == addMarketModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, addMarketModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddMarketModel addMarketModel) loading,
    required TResult Function(AddMarketModel addMarketModel) content,
    required TResult Function(AddMarketModel addMarketModel, String? message)
        success,
    required TResult Function(AddMarketModel addMarketModel, String message)
        failed,
  }) {
    return loading(addMarketModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddMarketModel addMarketModel)? loading,
    TResult? Function(AddMarketModel addMarketModel)? content,
    TResult? Function(AddMarketModel addMarketModel, String? message)? success,
    TResult? Function(AddMarketModel addMarketModel, String message)? failed,
  }) {
    return loading?.call(addMarketModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddMarketModel addMarketModel)? loading,
    TResult Function(AddMarketModel addMarketModel)? content,
    TResult Function(AddMarketModel addMarketModel, String? message)? success,
    TResult Function(AddMarketModel addMarketModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(addMarketModel);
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

abstract class _Loading implements AddMarketState {
  const factory _Loading(final AddMarketModel addMarketModel) = _$LoadingImpl;

  @override
  AddMarketModel get addMarketModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $AddMarketStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AddMarketModel addMarketModel});

  @override
  $AddMarketModelCopyWith<$Res> get addMarketModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$AddMarketStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addMarketModel = null,
  }) {
    return _then(_$ContentImpl(
      null == addMarketModel
          ? _value.addMarketModel
          : addMarketModel // ignore: cast_nullable_to_non_nullable
              as AddMarketModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.addMarketModel);

  @override
  final AddMarketModel addMarketModel;

  @override
  String toString() {
    return 'AddMarketState.content(addMarketModel: $addMarketModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.addMarketModel, addMarketModel) ||
                other.addMarketModel == addMarketModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, addMarketModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddMarketModel addMarketModel) loading,
    required TResult Function(AddMarketModel addMarketModel) content,
    required TResult Function(AddMarketModel addMarketModel, String? message)
        success,
    required TResult Function(AddMarketModel addMarketModel, String message)
        failed,
  }) {
    return content(addMarketModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddMarketModel addMarketModel)? loading,
    TResult? Function(AddMarketModel addMarketModel)? content,
    TResult? Function(AddMarketModel addMarketModel, String? message)? success,
    TResult? Function(AddMarketModel addMarketModel, String message)? failed,
  }) {
    return content?.call(addMarketModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddMarketModel addMarketModel)? loading,
    TResult Function(AddMarketModel addMarketModel)? content,
    TResult Function(AddMarketModel addMarketModel, String? message)? success,
    TResult Function(AddMarketModel addMarketModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(addMarketModel);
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

abstract class _Content implements AddMarketState {
  const factory _Content(final AddMarketModel addMarketModel) = _$ContentImpl;

  @override
  AddMarketModel get addMarketModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $AddMarketStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AddMarketModel addMarketModel, String? message});

  @override
  $AddMarketModelCopyWith<$Res> get addMarketModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$AddMarketStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addMarketModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == addMarketModel
          ? _value.addMarketModel
          : addMarketModel // ignore: cast_nullable_to_non_nullable
              as AddMarketModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.addMarketModel, this.message);

  @override
  final AddMarketModel addMarketModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'AddMarketState.success(addMarketModel: $addMarketModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.addMarketModel, addMarketModel) ||
                other.addMarketModel == addMarketModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, addMarketModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddMarketModel addMarketModel) loading,
    required TResult Function(AddMarketModel addMarketModel) content,
    required TResult Function(AddMarketModel addMarketModel, String? message)
        success,
    required TResult Function(AddMarketModel addMarketModel, String message)
        failed,
  }) {
    return success(addMarketModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddMarketModel addMarketModel)? loading,
    TResult? Function(AddMarketModel addMarketModel)? content,
    TResult? Function(AddMarketModel addMarketModel, String? message)? success,
    TResult? Function(AddMarketModel addMarketModel, String message)? failed,
  }) {
    return success?.call(addMarketModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddMarketModel addMarketModel)? loading,
    TResult Function(AddMarketModel addMarketModel)? content,
    TResult Function(AddMarketModel addMarketModel, String? message)? success,
    TResult Function(AddMarketModel addMarketModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(addMarketModel, message);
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

abstract class _Success implements AddMarketState {
  const factory _Success(
          final AddMarketModel addMarketModel, final String? message) =
      _$SuccessImpl;

  @override
  AddMarketModel get addMarketModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $AddMarketStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AddMarketModel addMarketModel, String message});

  @override
  $AddMarketModelCopyWith<$Res> get addMarketModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$AddMarketStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addMarketModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == addMarketModel
          ? _value.addMarketModel
          : addMarketModel // ignore: cast_nullable_to_non_nullable
              as AddMarketModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.addMarketModel, this.message);

  @override
  final AddMarketModel addMarketModel;
  @override
  final String message;

  @override
  String toString() {
    return 'AddMarketState.failed(addMarketModel: $addMarketModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.addMarketModel, addMarketModel) ||
                other.addMarketModel == addMarketModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, addMarketModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(AddMarketModel addMarketModel) loading,
    required TResult Function(AddMarketModel addMarketModel) content,
    required TResult Function(AddMarketModel addMarketModel, String? message)
        success,
    required TResult Function(AddMarketModel addMarketModel, String message)
        failed,
  }) {
    return failed(addMarketModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(AddMarketModel addMarketModel)? loading,
    TResult? Function(AddMarketModel addMarketModel)? content,
    TResult? Function(AddMarketModel addMarketModel, String? message)? success,
    TResult? Function(AddMarketModel addMarketModel, String message)? failed,
  }) {
    return failed?.call(addMarketModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(AddMarketModel addMarketModel)? loading,
    TResult Function(AddMarketModel addMarketModel)? content,
    TResult Function(AddMarketModel addMarketModel, String? message)? success,
    TResult Function(AddMarketModel addMarketModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(addMarketModel, message);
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

abstract class _Failed implements AddMarketState {
  const factory _Failed(
      final AddMarketModel addMarketModel, final String message) = _$FailedImpl;

  @override
  AddMarketModel get addMarketModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
