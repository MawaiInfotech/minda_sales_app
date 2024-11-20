// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheme_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SchemeListState {
  List<SchemeListModel> get schemeListModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<SchemeListModel> schemeListModel) loading,
    required TResult Function(List<SchemeListModel> schemeListModel) content,
    required TResult Function(List<SchemeListModel> schemeListModel) success,
    required TResult Function(
            List<SchemeListModel> schemeListModel, dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<SchemeListModel> schemeListModel)? loading,
    TResult? Function(List<SchemeListModel> schemeListModel)? content,
    TResult? Function(List<SchemeListModel> schemeListModel)? success,
    TResult? Function(List<SchemeListModel> schemeListModel, dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<SchemeListModel> schemeListModel)? loading,
    TResult Function(List<SchemeListModel> schemeListModel)? content,
    TResult Function(List<SchemeListModel> schemeListModel)? success,
    TResult Function(List<SchemeListModel> schemeListModel, dynamic message)?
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
  $SchemeListStateCopyWith<SchemeListState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SchemeListStateCopyWith<$Res> {
  factory $SchemeListStateCopyWith(
          SchemeListState value, $Res Function(SchemeListState) then) =
      _$SchemeListStateCopyWithImpl<$Res, SchemeListState>;
  @useResult
  $Res call({List<SchemeListModel> schemeListModel});
}

/// @nodoc
class _$SchemeListStateCopyWithImpl<$Res, $Val extends SchemeListState>
    implements $SchemeListStateCopyWith<$Res> {
  _$SchemeListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schemeListModel = null,
  }) {
    return _then(_value.copyWith(
      schemeListModel: null == schemeListModel
          ? _value.schemeListModel
          : schemeListModel // ignore: cast_nullable_to_non_nullable
              as List<SchemeListModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $SchemeListStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SchemeListModel> schemeListModel});
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$SchemeListStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schemeListModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == schemeListModel
          ? _value._schemeListModel
          : schemeListModel // ignore: cast_nullable_to_non_nullable
              as List<SchemeListModel>,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(final List<SchemeListModel> schemeListModel)
      : _schemeListModel = schemeListModel;

  final List<SchemeListModel> _schemeListModel;
  @override
  List<SchemeListModel> get schemeListModel {
    if (_schemeListModel is EqualUnmodifiableListView) return _schemeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schemeListModel);
  }

  @override
  String toString() {
    return 'SchemeListState.loading(schemeListModel: $schemeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            const DeepCollectionEquality()
                .equals(other._schemeListModel, _schemeListModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_schemeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<SchemeListModel> schemeListModel) loading,
    required TResult Function(List<SchemeListModel> schemeListModel) content,
    required TResult Function(List<SchemeListModel> schemeListModel) success,
    required TResult Function(
            List<SchemeListModel> schemeListModel, dynamic message)
        failed,
  }) {
    return loading(schemeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<SchemeListModel> schemeListModel)? loading,
    TResult? Function(List<SchemeListModel> schemeListModel)? content,
    TResult? Function(List<SchemeListModel> schemeListModel)? success,
    TResult? Function(List<SchemeListModel> schemeListModel, dynamic message)?
        failed,
  }) {
    return loading?.call(schemeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<SchemeListModel> schemeListModel)? loading,
    TResult Function(List<SchemeListModel> schemeListModel)? content,
    TResult Function(List<SchemeListModel> schemeListModel)? success,
    TResult Function(List<SchemeListModel> schemeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(schemeListModel);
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

abstract class _Loading implements SchemeListState {
  const factory _Loading(final List<SchemeListModel> schemeListModel) =
      _$LoadingImpl;

  @override
  List<SchemeListModel> get schemeListModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $SchemeListStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SchemeListModel> schemeListModel});
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$SchemeListStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schemeListModel = null,
  }) {
    return _then(_$ContentImpl(
      null == schemeListModel
          ? _value._schemeListModel
          : schemeListModel // ignore: cast_nullable_to_non_nullable
              as List<SchemeListModel>,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(final List<SchemeListModel> schemeListModel)
      : _schemeListModel = schemeListModel;

  final List<SchemeListModel> _schemeListModel;
  @override
  List<SchemeListModel> get schemeListModel {
    if (_schemeListModel is EqualUnmodifiableListView) return _schemeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schemeListModel);
  }

  @override
  String toString() {
    return 'SchemeListState.content(schemeListModel: $schemeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            const DeepCollectionEquality()
                .equals(other._schemeListModel, _schemeListModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_schemeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<SchemeListModel> schemeListModel) loading,
    required TResult Function(List<SchemeListModel> schemeListModel) content,
    required TResult Function(List<SchemeListModel> schemeListModel) success,
    required TResult Function(
            List<SchemeListModel> schemeListModel, dynamic message)
        failed,
  }) {
    return content(schemeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<SchemeListModel> schemeListModel)? loading,
    TResult? Function(List<SchemeListModel> schemeListModel)? content,
    TResult? Function(List<SchemeListModel> schemeListModel)? success,
    TResult? Function(List<SchemeListModel> schemeListModel, dynamic message)?
        failed,
  }) {
    return content?.call(schemeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<SchemeListModel> schemeListModel)? loading,
    TResult Function(List<SchemeListModel> schemeListModel)? content,
    TResult Function(List<SchemeListModel> schemeListModel)? success,
    TResult Function(List<SchemeListModel> schemeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(schemeListModel);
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

abstract class _Content implements SchemeListState {
  const factory _Content(final List<SchemeListModel> schemeListModel) =
      _$ContentImpl;

  @override
  List<SchemeListModel> get schemeListModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $SchemeListStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SchemeListModel> schemeListModel});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$SchemeListStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schemeListModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == schemeListModel
          ? _value._schemeListModel
          : schemeListModel // ignore: cast_nullable_to_non_nullable
              as List<SchemeListModel>,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(final List<SchemeListModel> schemeListModel)
      : _schemeListModel = schemeListModel;

  final List<SchemeListModel> _schemeListModel;
  @override
  List<SchemeListModel> get schemeListModel {
    if (_schemeListModel is EqualUnmodifiableListView) return _schemeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schemeListModel);
  }

  @override
  String toString() {
    return 'SchemeListState.success(schemeListModel: $schemeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            const DeepCollectionEquality()
                .equals(other._schemeListModel, _schemeListModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_schemeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<SchemeListModel> schemeListModel) loading,
    required TResult Function(List<SchemeListModel> schemeListModel) content,
    required TResult Function(List<SchemeListModel> schemeListModel) success,
    required TResult Function(
            List<SchemeListModel> schemeListModel, dynamic message)
        failed,
  }) {
    return success(schemeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<SchemeListModel> schemeListModel)? loading,
    TResult? Function(List<SchemeListModel> schemeListModel)? content,
    TResult? Function(List<SchemeListModel> schemeListModel)? success,
    TResult? Function(List<SchemeListModel> schemeListModel, dynamic message)?
        failed,
  }) {
    return success?.call(schemeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<SchemeListModel> schemeListModel)? loading,
    TResult Function(List<SchemeListModel> schemeListModel)? content,
    TResult Function(List<SchemeListModel> schemeListModel)? success,
    TResult Function(List<SchemeListModel> schemeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(schemeListModel);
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

abstract class _Success implements SchemeListState {
  const factory _Success(final List<SchemeListModel> schemeListModel) =
      _$SuccessImpl;

  @override
  List<SchemeListModel> get schemeListModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $SchemeListStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SchemeListModel> schemeListModel, dynamic message});
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$SchemeListStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? schemeListModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == schemeListModel
          ? _value._schemeListModel
          : schemeListModel // ignore: cast_nullable_to_non_nullable
              as List<SchemeListModel>,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(final List<SchemeListModel> schemeListModel, this.message)
      : _schemeListModel = schemeListModel;

  final List<SchemeListModel> _schemeListModel;
  @override
  List<SchemeListModel> get schemeListModel {
    if (_schemeListModel is EqualUnmodifiableListView) return _schemeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schemeListModel);
  }

  @override
  final dynamic message;

  @override
  String toString() {
    return 'SchemeListState.failed(schemeListModel: $schemeListModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            const DeepCollectionEquality()
                .equals(other._schemeListModel, _schemeListModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_schemeListModel),
      const DeepCollectionEquality().hash(message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<SchemeListModel> schemeListModel) loading,
    required TResult Function(List<SchemeListModel> schemeListModel) content,
    required TResult Function(List<SchemeListModel> schemeListModel) success,
    required TResult Function(
            List<SchemeListModel> schemeListModel, dynamic message)
        failed,
  }) {
    return failed(schemeListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<SchemeListModel> schemeListModel)? loading,
    TResult? Function(List<SchemeListModel> schemeListModel)? content,
    TResult? Function(List<SchemeListModel> schemeListModel)? success,
    TResult? Function(List<SchemeListModel> schemeListModel, dynamic message)?
        failed,
  }) {
    return failed?.call(schemeListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<SchemeListModel> schemeListModel)? loading,
    TResult Function(List<SchemeListModel> schemeListModel)? content,
    TResult Function(List<SchemeListModel> schemeListModel)? success,
    TResult Function(List<SchemeListModel> schemeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(schemeListModel, message);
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

abstract class _Failed implements SchemeListState {
  const factory _Failed(
          final List<SchemeListModel> schemeListModel, final dynamic message) =
      _$FailedImpl;

  @override
  List<SchemeListModel> get schemeListModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
