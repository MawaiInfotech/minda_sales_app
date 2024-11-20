// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complain_employee_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ComplainEmployeeListState {
  List<ComplainEmployeeListModel> get complainEmployeeListModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        loading,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        content,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        success,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult? Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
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
  $ComplainEmployeeListStateCopyWith<ComplainEmployeeListState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplainEmployeeListStateCopyWith<$Res> {
  factory $ComplainEmployeeListStateCopyWith(ComplainEmployeeListState value,
          $Res Function(ComplainEmployeeListState) then) =
      _$ComplainEmployeeListStateCopyWithImpl<$Res, ComplainEmployeeListState>;
  @useResult
  $Res call({List<ComplainEmployeeListModel> complainEmployeeListModel});
}

/// @nodoc
class _$ComplainEmployeeListStateCopyWithImpl<$Res,
        $Val extends ComplainEmployeeListState>
    implements $ComplainEmployeeListStateCopyWith<$Res> {
  _$ComplainEmployeeListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainEmployeeListModel = null,
  }) {
    return _then(_value.copyWith(
      complainEmployeeListModel: null == complainEmployeeListModel
          ? _value.complainEmployeeListModel
          : complainEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainEmployeeListModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $ComplainEmployeeListStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ComplainEmployeeListModel> complainEmployeeListModel});
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$ComplainEmployeeListStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainEmployeeListModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == complainEmployeeListModel
          ? _value._complainEmployeeListModel
          : complainEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainEmployeeListModel>,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(
      final List<ComplainEmployeeListModel> complainEmployeeListModel)
      : _complainEmployeeListModel = complainEmployeeListModel;

  final List<ComplainEmployeeListModel> _complainEmployeeListModel;
  @override
  List<ComplainEmployeeListModel> get complainEmployeeListModel {
    if (_complainEmployeeListModel is EqualUnmodifiableListView)
      return _complainEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_complainEmployeeListModel);
  }

  @override
  String toString() {
    return 'ComplainEmployeeListState.loading(complainEmployeeListModel: $complainEmployeeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            const DeepCollectionEquality().equals(
                other._complainEmployeeListModel, _complainEmployeeListModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_complainEmployeeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        loading,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        content,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        success,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)
        failed,
  }) {
    return loading(complainEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult? Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
        failed,
  }) {
    return loading?.call(complainEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(complainEmployeeListModel);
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

abstract class _Loading implements ComplainEmployeeListState {
  const factory _Loading(
          final List<ComplainEmployeeListModel> complainEmployeeListModel) =
      _$LoadingImpl;

  @override
  List<ComplainEmployeeListModel> get complainEmployeeListModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $ComplainEmployeeListStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ComplainEmployeeListModel> complainEmployeeListModel});
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ComplainEmployeeListStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainEmployeeListModel = null,
  }) {
    return _then(_$ContentImpl(
      null == complainEmployeeListModel
          ? _value._complainEmployeeListModel
          : complainEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainEmployeeListModel>,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(
      final List<ComplainEmployeeListModel> complainEmployeeListModel)
      : _complainEmployeeListModel = complainEmployeeListModel;

  final List<ComplainEmployeeListModel> _complainEmployeeListModel;
  @override
  List<ComplainEmployeeListModel> get complainEmployeeListModel {
    if (_complainEmployeeListModel is EqualUnmodifiableListView)
      return _complainEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_complainEmployeeListModel);
  }

  @override
  String toString() {
    return 'ComplainEmployeeListState.content(complainEmployeeListModel: $complainEmployeeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            const DeepCollectionEquality().equals(
                other._complainEmployeeListModel, _complainEmployeeListModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_complainEmployeeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        loading,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        content,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        success,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)
        failed,
  }) {
    return content(complainEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult? Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
        failed,
  }) {
    return content?.call(complainEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(complainEmployeeListModel);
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

abstract class _Content implements ComplainEmployeeListState {
  const factory _Content(
          final List<ComplainEmployeeListModel> complainEmployeeListModel) =
      _$ContentImpl;

  @override
  List<ComplainEmployeeListModel> get complainEmployeeListModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $ComplainEmployeeListStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ComplainEmployeeListModel> complainEmployeeListModel});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$ComplainEmployeeListStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainEmployeeListModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == complainEmployeeListModel
          ? _value._complainEmployeeListModel
          : complainEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainEmployeeListModel>,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(
      final List<ComplainEmployeeListModel> complainEmployeeListModel)
      : _complainEmployeeListModel = complainEmployeeListModel;

  final List<ComplainEmployeeListModel> _complainEmployeeListModel;
  @override
  List<ComplainEmployeeListModel> get complainEmployeeListModel {
    if (_complainEmployeeListModel is EqualUnmodifiableListView)
      return _complainEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_complainEmployeeListModel);
  }

  @override
  String toString() {
    return 'ComplainEmployeeListState.success(complainEmployeeListModel: $complainEmployeeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            const DeepCollectionEquality().equals(
                other._complainEmployeeListModel, _complainEmployeeListModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_complainEmployeeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        loading,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        content,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        success,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)
        failed,
  }) {
    return success(complainEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult? Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
        failed,
  }) {
    return success?.call(complainEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(complainEmployeeListModel);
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

abstract class _Success implements ComplainEmployeeListState {
  const factory _Success(
          final List<ComplainEmployeeListModel> complainEmployeeListModel) =
      _$SuccessImpl;

  @override
  List<ComplainEmployeeListModel> get complainEmployeeListModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $ComplainEmployeeListStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<ComplainEmployeeListModel> complainEmployeeListModel,
      dynamic message});
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$ComplainEmployeeListStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complainEmployeeListModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == complainEmployeeListModel
          ? _value._complainEmployeeListModel
          : complainEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<ComplainEmployeeListModel>,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(
      final List<ComplainEmployeeListModel> complainEmployeeListModel,
      this.message)
      : _complainEmployeeListModel = complainEmployeeListModel;

  final List<ComplainEmployeeListModel> _complainEmployeeListModel;
  @override
  List<ComplainEmployeeListModel> get complainEmployeeListModel {
    if (_complainEmployeeListModel is EqualUnmodifiableListView)
      return _complainEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_complainEmployeeListModel);
  }

  @override
  final dynamic message;

  @override
  String toString() {
    return 'ComplainEmployeeListState.failed(complainEmployeeListModel: $complainEmployeeListModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            const DeepCollectionEquality().equals(
                other._complainEmployeeListModel, _complainEmployeeListModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_complainEmployeeListModel),
      const DeepCollectionEquality().hash(message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        loading,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        content,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)
        success,
    required TResult Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)
        failed,
  }) {
    return failed(complainEmployeeListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult? Function(
            List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult? Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
        failed,
  }) {
    return failed?.call(complainEmployeeListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        loading,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        content,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel)?
        success,
    TResult Function(List<ComplainEmployeeListModel> complainEmployeeListModel,
            dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(complainEmployeeListModel, message);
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

abstract class _Failed implements ComplainEmployeeListState {
  const factory _Failed(
      final List<ComplainEmployeeListModel> complainEmployeeListModel,
      final dynamic message) = _$FailedImpl;

  @override
  List<ComplainEmployeeListModel> get complainEmployeeListModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
