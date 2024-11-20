// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_details_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LocationDetailsState {
  List<LocationDetailsModel> get locationDetailsModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        loading,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        content,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        success,
    required TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult? Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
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
  $LocationDetailsStateCopyWith<LocationDetailsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationDetailsStateCopyWith<$Res> {
  factory $LocationDetailsStateCopyWith(LocationDetailsState value,
          $Res Function(LocationDetailsState) then) =
      _$LocationDetailsStateCopyWithImpl<$Res, LocationDetailsState>;
  @useResult
  $Res call({List<LocationDetailsModel> locationDetailsModel});
}

/// @nodoc
class _$LocationDetailsStateCopyWithImpl<$Res,
        $Val extends LocationDetailsState>
    implements $LocationDetailsStateCopyWith<$Res> {
  _$LocationDetailsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationDetailsModel = null,
  }) {
    return _then(_value.copyWith(
      locationDetailsModel: null == locationDetailsModel
          ? _value.locationDetailsModel
          : locationDetailsModel // ignore: cast_nullable_to_non_nullable
              as List<LocationDetailsModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $LocationDetailsStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<LocationDetailsModel> locationDetailsModel});
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$LocationDetailsStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationDetailsModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == locationDetailsModel
          ? _value._locationDetailsModel
          : locationDetailsModel // ignore: cast_nullable_to_non_nullable
              as List<LocationDetailsModel>,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(final List<LocationDetailsModel> locationDetailsModel)
      : _locationDetailsModel = locationDetailsModel;

  final List<LocationDetailsModel> _locationDetailsModel;
  @override
  List<LocationDetailsModel> get locationDetailsModel {
    if (_locationDetailsModel is EqualUnmodifiableListView)
      return _locationDetailsModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locationDetailsModel);
  }

  @override
  String toString() {
    return 'LocationDetailsState.loading(locationDetailsModel: $locationDetailsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            const DeepCollectionEquality()
                .equals(other._locationDetailsModel, _locationDetailsModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_locationDetailsModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        loading,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        content,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        success,
    required TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)
        failed,
  }) {
    return loading(locationDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult? Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
        failed,
  }) {
    return loading?.call(locationDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(locationDetailsModel);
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

abstract class _Loading implements LocationDetailsState {
  const factory _Loading(
      final List<LocationDetailsModel> locationDetailsModel) = _$LoadingImpl;

  @override
  List<LocationDetailsModel> get locationDetailsModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $LocationDetailsStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<LocationDetailsModel> locationDetailsModel});
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$LocationDetailsStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationDetailsModel = null,
  }) {
    return _then(_$ContentImpl(
      null == locationDetailsModel
          ? _value._locationDetailsModel
          : locationDetailsModel // ignore: cast_nullable_to_non_nullable
              as List<LocationDetailsModel>,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(final List<LocationDetailsModel> locationDetailsModel)
      : _locationDetailsModel = locationDetailsModel;

  final List<LocationDetailsModel> _locationDetailsModel;
  @override
  List<LocationDetailsModel> get locationDetailsModel {
    if (_locationDetailsModel is EqualUnmodifiableListView)
      return _locationDetailsModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locationDetailsModel);
  }

  @override
  String toString() {
    return 'LocationDetailsState.content(locationDetailsModel: $locationDetailsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            const DeepCollectionEquality()
                .equals(other._locationDetailsModel, _locationDetailsModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_locationDetailsModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        loading,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        content,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        success,
    required TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)
        failed,
  }) {
    return content(locationDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult? Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
        failed,
  }) {
    return content?.call(locationDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(locationDetailsModel);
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

abstract class _Content implements LocationDetailsState {
  const factory _Content(
      final List<LocationDetailsModel> locationDetailsModel) = _$ContentImpl;

  @override
  List<LocationDetailsModel> get locationDetailsModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $LocationDetailsStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<LocationDetailsModel> locationDetailsModel});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$LocationDetailsStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationDetailsModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == locationDetailsModel
          ? _value._locationDetailsModel
          : locationDetailsModel // ignore: cast_nullable_to_non_nullable
              as List<LocationDetailsModel>,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(final List<LocationDetailsModel> locationDetailsModel)
      : _locationDetailsModel = locationDetailsModel;

  final List<LocationDetailsModel> _locationDetailsModel;
  @override
  List<LocationDetailsModel> get locationDetailsModel {
    if (_locationDetailsModel is EqualUnmodifiableListView)
      return _locationDetailsModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locationDetailsModel);
  }

  @override
  String toString() {
    return 'LocationDetailsState.success(locationDetailsModel: $locationDetailsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            const DeepCollectionEquality()
                .equals(other._locationDetailsModel, _locationDetailsModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_locationDetailsModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        loading,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        content,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        success,
    required TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)
        failed,
  }) {
    return success(locationDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult? Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
        failed,
  }) {
    return success?.call(locationDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(locationDetailsModel);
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

abstract class _Success implements LocationDetailsState {
  const factory _Success(
      final List<LocationDetailsModel> locationDetailsModel) = _$SuccessImpl;

  @override
  List<LocationDetailsModel> get locationDetailsModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $LocationDetailsStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<LocationDetailsModel> locationDetailsModel, dynamic message});
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$LocationDetailsStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationDetailsModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == locationDetailsModel
          ? _value._locationDetailsModel
          : locationDetailsModel // ignore: cast_nullable_to_non_nullable
              as List<LocationDetailsModel>,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(
      final List<LocationDetailsModel> locationDetailsModel, this.message)
      : _locationDetailsModel = locationDetailsModel;

  final List<LocationDetailsModel> _locationDetailsModel;
  @override
  List<LocationDetailsModel> get locationDetailsModel {
    if (_locationDetailsModel is EqualUnmodifiableListView)
      return _locationDetailsModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locationDetailsModel);
  }

  @override
  final dynamic message;

  @override
  String toString() {
    return 'LocationDetailsState.failed(locationDetailsModel: $locationDetailsModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            const DeepCollectionEquality()
                .equals(other._locationDetailsModel, _locationDetailsModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_locationDetailsModel),
      const DeepCollectionEquality().hash(message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        loading,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        content,
    required TResult Function(List<LocationDetailsModel> locationDetailsModel)
        success,
    required TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)
        failed,
  }) {
    return failed(locationDetailsModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult? Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult? Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
        failed,
  }) {
    return failed?.call(locationDetailsModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? loading,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? content,
    TResult Function(List<LocationDetailsModel> locationDetailsModel)? success,
    TResult Function(
            List<LocationDetailsModel> locationDetailsModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(locationDetailsModel, message);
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

abstract class _Failed implements LocationDetailsState {
  const factory _Failed(final List<LocationDetailsModel> locationDetailsModel,
      final dynamic message) = _$FailedImpl;

  @override
  List<LocationDetailsModel> get locationDetailsModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
