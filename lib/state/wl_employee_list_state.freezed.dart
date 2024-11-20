// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wl_employee_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$WlEmployeeListState {
  List<WlEmployeeListModel> get wlEmployeeListModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        loading,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        content,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        success,
    required TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult? Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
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
  $WlEmployeeListStateCopyWith<WlEmployeeListState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WlEmployeeListStateCopyWith<$Res> {
  factory $WlEmployeeListStateCopyWith(
          WlEmployeeListState value, $Res Function(WlEmployeeListState) then) =
      _$WlEmployeeListStateCopyWithImpl<$Res, WlEmployeeListState>;
  @useResult
  $Res call({List<WlEmployeeListModel> wlEmployeeListModel});
}

/// @nodoc
class _$WlEmployeeListStateCopyWithImpl<$Res, $Val extends WlEmployeeListState>
    implements $WlEmployeeListStateCopyWith<$Res> {
  _$WlEmployeeListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wlEmployeeListModel = null,
  }) {
    return _then(_value.copyWith(
      wlEmployeeListModel: null == wlEmployeeListModel
          ? _value.wlEmployeeListModel
          : wlEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<WlEmployeeListModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $WlEmployeeListStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WlEmployeeListModel> wlEmployeeListModel});
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$WlEmployeeListStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wlEmployeeListModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == wlEmployeeListModel
          ? _value._wlEmployeeListModel
          : wlEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<WlEmployeeListModel>,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(final List<WlEmployeeListModel> wlEmployeeListModel)
      : _wlEmployeeListModel = wlEmployeeListModel;

  final List<WlEmployeeListModel> _wlEmployeeListModel;
  @override
  List<WlEmployeeListModel> get wlEmployeeListModel {
    if (_wlEmployeeListModel is EqualUnmodifiableListView)
      return _wlEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_wlEmployeeListModel);
  }

  @override
  String toString() {
    return 'WlEmployeeListState.loading(wlEmployeeListModel: $wlEmployeeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            const DeepCollectionEquality()
                .equals(other._wlEmployeeListModel, _wlEmployeeListModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_wlEmployeeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        loading,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        content,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        success,
    required TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)
        failed,
  }) {
    return loading(wlEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult? Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
        failed,
  }) {
    return loading?.call(wlEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(wlEmployeeListModel);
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

abstract class _Loading implements WlEmployeeListState {
  const factory _Loading(final List<WlEmployeeListModel> wlEmployeeListModel) =
      _$LoadingImpl;

  @override
  List<WlEmployeeListModel> get wlEmployeeListModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $WlEmployeeListStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WlEmployeeListModel> wlEmployeeListModel});
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$WlEmployeeListStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wlEmployeeListModel = null,
  }) {
    return _then(_$ContentImpl(
      null == wlEmployeeListModel
          ? _value._wlEmployeeListModel
          : wlEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<WlEmployeeListModel>,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(final List<WlEmployeeListModel> wlEmployeeListModel)
      : _wlEmployeeListModel = wlEmployeeListModel;

  final List<WlEmployeeListModel> _wlEmployeeListModel;
  @override
  List<WlEmployeeListModel> get wlEmployeeListModel {
    if (_wlEmployeeListModel is EqualUnmodifiableListView)
      return _wlEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_wlEmployeeListModel);
  }

  @override
  String toString() {
    return 'WlEmployeeListState.content(wlEmployeeListModel: $wlEmployeeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            const DeepCollectionEquality()
                .equals(other._wlEmployeeListModel, _wlEmployeeListModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_wlEmployeeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        loading,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        content,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        success,
    required TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)
        failed,
  }) {
    return content(wlEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult? Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
        failed,
  }) {
    return content?.call(wlEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(wlEmployeeListModel);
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

abstract class _Content implements WlEmployeeListState {
  const factory _Content(final List<WlEmployeeListModel> wlEmployeeListModel) =
      _$ContentImpl;

  @override
  List<WlEmployeeListModel> get wlEmployeeListModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $WlEmployeeListStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WlEmployeeListModel> wlEmployeeListModel});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$WlEmployeeListStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wlEmployeeListModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == wlEmployeeListModel
          ? _value._wlEmployeeListModel
          : wlEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<WlEmployeeListModel>,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(final List<WlEmployeeListModel> wlEmployeeListModel)
      : _wlEmployeeListModel = wlEmployeeListModel;

  final List<WlEmployeeListModel> _wlEmployeeListModel;
  @override
  List<WlEmployeeListModel> get wlEmployeeListModel {
    if (_wlEmployeeListModel is EqualUnmodifiableListView)
      return _wlEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_wlEmployeeListModel);
  }

  @override
  String toString() {
    return 'WlEmployeeListState.success(wlEmployeeListModel: $wlEmployeeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            const DeepCollectionEquality()
                .equals(other._wlEmployeeListModel, _wlEmployeeListModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_wlEmployeeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        loading,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        content,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        success,
    required TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)
        failed,
  }) {
    return success(wlEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult? Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
        failed,
  }) {
    return success?.call(wlEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(wlEmployeeListModel);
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

abstract class _Success implements WlEmployeeListState {
  const factory _Success(final List<WlEmployeeListModel> wlEmployeeListModel) =
      _$SuccessImpl;

  @override
  List<WlEmployeeListModel> get wlEmployeeListModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $WlEmployeeListStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WlEmployeeListModel> wlEmployeeListModel, dynamic message});
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$WlEmployeeListStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wlEmployeeListModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == wlEmployeeListModel
          ? _value._wlEmployeeListModel
          : wlEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<WlEmployeeListModel>,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(
      final List<WlEmployeeListModel> wlEmployeeListModel, this.message)
      : _wlEmployeeListModel = wlEmployeeListModel;

  final List<WlEmployeeListModel> _wlEmployeeListModel;
  @override
  List<WlEmployeeListModel> get wlEmployeeListModel {
    if (_wlEmployeeListModel is EqualUnmodifiableListView)
      return _wlEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_wlEmployeeListModel);
  }

  @override
  final dynamic message;

  @override
  String toString() {
    return 'WlEmployeeListState.failed(wlEmployeeListModel: $wlEmployeeListModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            const DeepCollectionEquality()
                .equals(other._wlEmployeeListModel, _wlEmployeeListModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_wlEmployeeListModel),
      const DeepCollectionEquality().hash(message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        loading,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        content,
    required TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)
        success,
    required TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)
        failed,
  }) {
    return failed(wlEmployeeListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult? Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult? Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
        failed,
  }) {
    return failed?.call(wlEmployeeListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? loading,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? content,
    TResult Function(List<WlEmployeeListModel> wlEmployeeListModel)? success,
    TResult Function(
            List<WlEmployeeListModel> wlEmployeeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(wlEmployeeListModel, message);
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

abstract class _Failed implements WlEmployeeListState {
  const factory _Failed(final List<WlEmployeeListModel> wlEmployeeListModel,
      final dynamic message) = _$FailedImpl;

  @override
  List<WlEmployeeListModel> get wlEmployeeListModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
