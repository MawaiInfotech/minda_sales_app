// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complain_history_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ComplainHistoryState {
  List<ComplainHistoryModel> get complainHistoryModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        loading,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        content,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        success,
    required TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult? Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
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
  $ComplainHistoryStateCopyWith<ComplainHistoryState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplainHistoryStateCopyWith<$Res> {
  factory $ComplainHistoryStateCopyWith(ComplainHistoryState value,
          $Res Function(ComplainHistoryState) then) =
      _$ComplainHistoryStateCopyWithImpl<$Res, ComplainHistoryState>;
  @useResult
  $Res call({List<ComplainHistoryModel> complainHistoryModel});
}

/// @nodoc
class _$ComplainHistoryStateCopyWithImpl<$Res,
        $Val extends ComplainHistoryState>
    implements $ComplainHistoryStateCopyWith<$Res> {
  _$ComplainHistoryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainHistoryModel = null,
  }) {
    return _then(_value.copyWith(
      complainHistoryModel: null == complainHistoryModel
          ? _value.complainHistoryModel
          : complainHistoryModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainHistoryModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $ComplainHistoryStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ComplainHistoryModel> complainHistoryModel});
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$ComplainHistoryStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainHistoryModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == complainHistoryModel
          ? _value._complainHistoryModel
          : complainHistoryModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainHistoryModel>,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(final List<ComplainHistoryModel> complainHistoryModel)
      : _complainHistoryModel = complainHistoryModel;

  final List<ComplainHistoryModel> _complainHistoryModel;
  @override
  List<ComplainHistoryModel> get complainHistoryModel {
    if (_complainHistoryModel is EqualUnmodifiableListView)
      return _complainHistoryModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_complainHistoryModel);
  }

  @override
  String toString() {
    return 'ComplainHistoryState.loading(complainHistoryModel: $complainHistoryModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            const DeepCollectionEquality()
                .equals(other._complainHistoryModel, _complainHistoryModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_complainHistoryModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        loading,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        content,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        success,
    required TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)
        failed,
  }) {
    return loading(complainHistoryModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult? Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
        failed,
  }) {
    return loading?.call(complainHistoryModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(complainHistoryModel);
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

abstract class _Loading implements ComplainHistoryState {
  const factory _Loading(
      final List<ComplainHistoryModel> complainHistoryModel) = _$LoadingImpl;

  @override
  List<ComplainHistoryModel> get complainHistoryModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $ComplainHistoryStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ComplainHistoryModel> complainHistoryModel});
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ComplainHistoryStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainHistoryModel = null,
  }) {
    return _then(_$ContentImpl(
      null == complainHistoryModel
          ? _value._complainHistoryModel
          : complainHistoryModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainHistoryModel>,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(final List<ComplainHistoryModel> complainHistoryModel)
      : _complainHistoryModel = complainHistoryModel;

  final List<ComplainHistoryModel> _complainHistoryModel;
  @override
  List<ComplainHistoryModel> get complainHistoryModel {
    if (_complainHistoryModel is EqualUnmodifiableListView)
      return _complainHistoryModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_complainHistoryModel);
  }

  @override
  String toString() {
    return 'ComplainHistoryState.content(complainHistoryModel: $complainHistoryModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            const DeepCollectionEquality()
                .equals(other._complainHistoryModel, _complainHistoryModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_complainHistoryModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        loading,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        content,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        success,
    required TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)
        failed,
  }) {
    return content(complainHistoryModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult? Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
        failed,
  }) {
    return content?.call(complainHistoryModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(complainHistoryModel);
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

abstract class _Content implements ComplainHistoryState {
  const factory _Content(
      final List<ComplainHistoryModel> complainHistoryModel) = _$ContentImpl;

  @override
  List<ComplainHistoryModel> get complainHistoryModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $ComplainHistoryStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ComplainHistoryModel> complainHistoryModel});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$ComplainHistoryStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainHistoryModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == complainHistoryModel
          ? _value._complainHistoryModel
          : complainHistoryModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainHistoryModel>,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(final List<ComplainHistoryModel> complainHistoryModel)
      : _complainHistoryModel = complainHistoryModel;

  final List<ComplainHistoryModel> _complainHistoryModel;
  @override
  List<ComplainHistoryModel> get complainHistoryModel {
    if (_complainHistoryModel is EqualUnmodifiableListView)
      return _complainHistoryModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_complainHistoryModel);
  }

  @override
  String toString() {
    return 'ComplainHistoryState.success(complainHistoryModel: $complainHistoryModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            const DeepCollectionEquality()
                .equals(other._complainHistoryModel, _complainHistoryModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_complainHistoryModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        loading,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        content,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        success,
    required TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)
        failed,
  }) {
    return success(complainHistoryModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult? Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
        failed,
  }) {
    return success?.call(complainHistoryModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(complainHistoryModel);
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

abstract class _Success implements ComplainHistoryState {
  const factory _Success(
      final List<ComplainHistoryModel> complainHistoryModel) = _$SuccessImpl;

  @override
  List<ComplainHistoryModel> get complainHistoryModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $ComplainHistoryStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ComplainHistoryModel> complainHistoryModel, dynamic message});
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$ComplainHistoryStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainHistoryModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == complainHistoryModel
          ? _value._complainHistoryModel
          : complainHistoryModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainHistoryModel>,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(
      final List<ComplainHistoryModel> complainHistoryModel, this.message)
      : _complainHistoryModel = complainHistoryModel;

  final List<ComplainHistoryModel> _complainHistoryModel;
  @override
  List<ComplainHistoryModel> get complainHistoryModel {
    if (_complainHistoryModel is EqualUnmodifiableListView)
      return _complainHistoryModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_complainHistoryModel);
  }

  @override
  final dynamic message;

  @override
  String toString() {
    return 'ComplainHistoryState.failed(complainHistoryModel: $complainHistoryModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            const DeepCollectionEquality()
                .equals(other._complainHistoryModel, _complainHistoryModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_complainHistoryModel),
      const DeepCollectionEquality().hash(message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        loading,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        content,
    required TResult Function(List<ComplainHistoryModel> complainHistoryModel)
        success,
    required TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)
        failed,
  }) {
    return failed(complainHistoryModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult? Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult? Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
        failed,
  }) {
    return failed?.call(complainHistoryModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? loading,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? content,
    TResult Function(List<ComplainHistoryModel> complainHistoryModel)? success,
    TResult Function(
            List<ComplainHistoryModel> complainHistoryModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(complainHistoryModel, message);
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

abstract class _Failed implements ComplainHistoryState {
  const factory _Failed(final List<ComplainHistoryModel> complainHistoryModel,
      final dynamic message) = _$FailedImpl;

  @override
  List<ComplainHistoryModel> get complainHistoryModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
