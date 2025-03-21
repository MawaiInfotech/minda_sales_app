// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aging_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AgingState {
  List<AgingModel> get agingModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<AgingModel> agingModel) loading,
    required TResult Function(List<AgingModel> agingModel) content,
    required TResult Function(List<AgingModel> agingModel) success,
    required TResult Function(List<AgingModel> agingModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<AgingModel> agingModel)? loading,
    TResult? Function(List<AgingModel> agingModel)? content,
    TResult? Function(List<AgingModel> agingModel)? success,
    TResult? Function(List<AgingModel> agingModel, String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<AgingModel> agingModel)? loading,
    TResult Function(List<AgingModel> agingModel)? content,
    TResult Function(List<AgingModel> agingModel)? success,
    TResult Function(List<AgingModel> agingModel, String message)? failed,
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
  $AgingStateCopyWith<AgingState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AgingStateCopyWith<$Res> {
  factory $AgingStateCopyWith(
          AgingState value, $Res Function(AgingState) then) =
      _$AgingStateCopyWithImpl<$Res, AgingState>;
  @useResult
  $Res call({List<AgingModel> agingModel});
}

/// @nodoc
class _$AgingStateCopyWithImpl<$Res, $Val extends AgingState>
    implements $AgingStateCopyWith<$Res> {
  _$AgingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? agingModel = null,
  }) {
    return _then(_value.copyWith(
      agingModel: null == agingModel
          ? _value.agingModel
          : agingModel // ignore: cast_nullable_to_non_nullable
              as List<AgingModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $AgingStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AgingModel> agingModel});
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$AgingStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? agingModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == agingModel
          ? _value._agingModel
          : agingModel // ignore: cast_nullable_to_non_nullable
              as List<AgingModel>,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(final List<AgingModel> agingModel)
      : _agingModel = agingModel;

  final List<AgingModel> _agingModel;
  @override
  List<AgingModel> get agingModel {
    if (_agingModel is EqualUnmodifiableListView) return _agingModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_agingModel);
  }

  @override
  String toString() {
    return 'AgingState.loading(agingModel: $agingModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            const DeepCollectionEquality()
                .equals(other._agingModel, _agingModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_agingModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<AgingModel> agingModel) loading,
    required TResult Function(List<AgingModel> agingModel) content,
    required TResult Function(List<AgingModel> agingModel) success,
    required TResult Function(List<AgingModel> agingModel, String message)
        failed,
  }) {
    return loading(agingModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<AgingModel> agingModel)? loading,
    TResult? Function(List<AgingModel> agingModel)? content,
    TResult? Function(List<AgingModel> agingModel)? success,
    TResult? Function(List<AgingModel> agingModel, String message)? failed,
  }) {
    return loading?.call(agingModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<AgingModel> agingModel)? loading,
    TResult Function(List<AgingModel> agingModel)? content,
    TResult Function(List<AgingModel> agingModel)? success,
    TResult Function(List<AgingModel> agingModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(agingModel);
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

abstract class _Loading implements AgingState {
  const factory _Loading(final List<AgingModel> agingModel) = _$LoadingImpl;

  @override
  List<AgingModel> get agingModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $AgingStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AgingModel> agingModel});
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$AgingStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? agingModel = null,
  }) {
    return _then(_$ContentImpl(
      null == agingModel
          ? _value._agingModel
          : agingModel // ignore: cast_nullable_to_non_nullable
              as List<AgingModel>,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(final List<AgingModel> agingModel)
      : _agingModel = agingModel;

  final List<AgingModel> _agingModel;
  @override
  List<AgingModel> get agingModel {
    if (_agingModel is EqualUnmodifiableListView) return _agingModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_agingModel);
  }

  @override
  String toString() {
    return 'AgingState.content(agingModel: $agingModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            const DeepCollectionEquality()
                .equals(other._agingModel, _agingModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_agingModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<AgingModel> agingModel) loading,
    required TResult Function(List<AgingModel> agingModel) content,
    required TResult Function(List<AgingModel> agingModel) success,
    required TResult Function(List<AgingModel> agingModel, String message)
        failed,
  }) {
    return content(agingModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<AgingModel> agingModel)? loading,
    TResult? Function(List<AgingModel> agingModel)? content,
    TResult? Function(List<AgingModel> agingModel)? success,
    TResult? Function(List<AgingModel> agingModel, String message)? failed,
  }) {
    return content?.call(agingModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<AgingModel> agingModel)? loading,
    TResult Function(List<AgingModel> agingModel)? content,
    TResult Function(List<AgingModel> agingModel)? success,
    TResult Function(List<AgingModel> agingModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(agingModel);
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

abstract class _Content implements AgingState {
  const factory _Content(final List<AgingModel> agingModel) = _$ContentImpl;

  @override
  List<AgingModel> get agingModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $AgingStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AgingModel> agingModel});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$AgingStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? agingModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == agingModel
          ? _value._agingModel
          : agingModel // ignore: cast_nullable_to_non_nullable
              as List<AgingModel>,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(final List<AgingModel> agingModel)
      : _agingModel = agingModel;

  final List<AgingModel> _agingModel;
  @override
  List<AgingModel> get agingModel {
    if (_agingModel is EqualUnmodifiableListView) return _agingModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_agingModel);
  }

  @override
  String toString() {
    return 'AgingState.success(agingModel: $agingModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            const DeepCollectionEquality()
                .equals(other._agingModel, _agingModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_agingModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<AgingModel> agingModel) loading,
    required TResult Function(List<AgingModel> agingModel) content,
    required TResult Function(List<AgingModel> agingModel) success,
    required TResult Function(List<AgingModel> agingModel, String message)
        failed,
  }) {
    return success(agingModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<AgingModel> agingModel)? loading,
    TResult? Function(List<AgingModel> agingModel)? content,
    TResult? Function(List<AgingModel> agingModel)? success,
    TResult? Function(List<AgingModel> agingModel, String message)? failed,
  }) {
    return success?.call(agingModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<AgingModel> agingModel)? loading,
    TResult Function(List<AgingModel> agingModel)? content,
    TResult Function(List<AgingModel> agingModel)? success,
    TResult Function(List<AgingModel> agingModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(agingModel);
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

abstract class _Success implements AgingState {
  const factory _Success(final List<AgingModel> agingModel) = _$SuccessImpl;

  @override
  List<AgingModel> get agingModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $AgingStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AgingModel> agingModel, String message});
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$AgingStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? agingModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == agingModel
          ? _value._agingModel
          : agingModel // ignore: cast_nullable_to_non_nullable
              as List<AgingModel>,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(final List<AgingModel> agingModel, this.message)
      : _agingModel = agingModel;

  final List<AgingModel> _agingModel;
  @override
  List<AgingModel> get agingModel {
    if (_agingModel is EqualUnmodifiableListView) return _agingModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_agingModel);
  }

  @override
  final String message;

  @override
  String toString() {
    return 'AgingState.failed(agingModel: $agingModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            const DeepCollectionEquality()
                .equals(other._agingModel, _agingModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_agingModel), message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<AgingModel> agingModel) loading,
    required TResult Function(List<AgingModel> agingModel) content,
    required TResult Function(List<AgingModel> agingModel) success,
    required TResult Function(List<AgingModel> agingModel, String message)
        failed,
  }) {
    return failed(agingModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<AgingModel> agingModel)? loading,
    TResult? Function(List<AgingModel> agingModel)? content,
    TResult? Function(List<AgingModel> agingModel)? success,
    TResult? Function(List<AgingModel> agingModel, String message)? failed,
  }) {
    return failed?.call(agingModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<AgingModel> agingModel)? loading,
    TResult Function(List<AgingModel> agingModel)? content,
    TResult Function(List<AgingModel> agingModel)? success,
    TResult Function(List<AgingModel> agingModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(agingModel, message);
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

abstract class _Failed implements AgingState {
  const factory _Failed(
      final List<AgingModel> agingModel, final String message) = _$FailedImpl;

  @override
  List<AgingModel> get agingModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
