// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_report_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ServiceReportListState {
  List<ServiceReportListModel> get serviceReportListModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        loading,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        content,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        success,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel,
            dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel,
            dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult Function(List<ServiceReportListModel> serviceReportListModel,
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
  $ServiceReportListStateCopyWith<ServiceReportListState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceReportListStateCopyWith<$Res> {
  factory $ServiceReportListStateCopyWith(ServiceReportListState value,
          $Res Function(ServiceReportListState) then) =
      _$ServiceReportListStateCopyWithImpl<$Res, ServiceReportListState>;
  @useResult
  $Res call({List<ServiceReportListModel> serviceReportListModel});
}

/// @nodoc
class _$ServiceReportListStateCopyWithImpl<$Res,
        $Val extends ServiceReportListState>
    implements $ServiceReportListStateCopyWith<$Res> {
  _$ServiceReportListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceReportListModel = null,
  }) {
    return _then(_value.copyWith(
      serviceReportListModel: null == serviceReportListModel
          ? _value.serviceReportListModel
          : serviceReportListModel // ignore: cast_nullable_to_non_nullable
              as List<ServiceReportListModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $ServiceReportListStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ServiceReportListModel> serviceReportListModel});
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$ServiceReportListStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceReportListModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == serviceReportListModel
          ? _value._serviceReportListModel
          : serviceReportListModel // ignore: cast_nullable_to_non_nullable
              as List<ServiceReportListModel>,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(final List<ServiceReportListModel> serviceReportListModel)
      : _serviceReportListModel = serviceReportListModel;

  final List<ServiceReportListModel> _serviceReportListModel;
  @override
  List<ServiceReportListModel> get serviceReportListModel {
    if (_serviceReportListModel is EqualUnmodifiableListView)
      return _serviceReportListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_serviceReportListModel);
  }

  @override
  String toString() {
    return 'ServiceReportListState.loading(serviceReportListModel: $serviceReportListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            const DeepCollectionEquality().equals(
                other._serviceReportListModel, _serviceReportListModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_serviceReportListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        loading,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        content,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        success,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel,
            dynamic message)
        failed,
  }) {
    return loading(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel,
            dynamic message)?
        failed,
  }) {
    return loading?.call(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult Function(List<ServiceReportListModel> serviceReportListModel,
            dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(serviceReportListModel);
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

abstract class _Loading implements ServiceReportListState {
  const factory _Loading(
          final List<ServiceReportListModel> serviceReportListModel) =
      _$LoadingImpl;

  @override
  List<ServiceReportListModel> get serviceReportListModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $ServiceReportListStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ServiceReportListModel> serviceReportListModel});
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ServiceReportListStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceReportListModel = null,
  }) {
    return _then(_$ContentImpl(
      null == serviceReportListModel
          ? _value._serviceReportListModel
          : serviceReportListModel // ignore: cast_nullable_to_non_nullable
              as List<ServiceReportListModel>,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(final List<ServiceReportListModel> serviceReportListModel)
      : _serviceReportListModel = serviceReportListModel;

  final List<ServiceReportListModel> _serviceReportListModel;
  @override
  List<ServiceReportListModel> get serviceReportListModel {
    if (_serviceReportListModel is EqualUnmodifiableListView)
      return _serviceReportListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_serviceReportListModel);
  }

  @override
  String toString() {
    return 'ServiceReportListState.content(serviceReportListModel: $serviceReportListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            const DeepCollectionEquality().equals(
                other._serviceReportListModel, _serviceReportListModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_serviceReportListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        loading,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        content,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        success,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel,
            dynamic message)
        failed,
  }) {
    return content(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel,
            dynamic message)?
        failed,
  }) {
    return content?.call(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult Function(List<ServiceReportListModel> serviceReportListModel,
            dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(serviceReportListModel);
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

abstract class _Content implements ServiceReportListState {
  const factory _Content(
          final List<ServiceReportListModel> serviceReportListModel) =
      _$ContentImpl;

  @override
  List<ServiceReportListModel> get serviceReportListModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $ServiceReportListStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ServiceReportListModel> serviceReportListModel});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$ServiceReportListStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceReportListModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == serviceReportListModel
          ? _value._serviceReportListModel
          : serviceReportListModel // ignore: cast_nullable_to_non_nullable
              as List<ServiceReportListModel>,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(final List<ServiceReportListModel> serviceReportListModel)
      : _serviceReportListModel = serviceReportListModel;

  final List<ServiceReportListModel> _serviceReportListModel;
  @override
  List<ServiceReportListModel> get serviceReportListModel {
    if (_serviceReportListModel is EqualUnmodifiableListView)
      return _serviceReportListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_serviceReportListModel);
  }

  @override
  String toString() {
    return 'ServiceReportListState.success(serviceReportListModel: $serviceReportListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            const DeepCollectionEquality().equals(
                other._serviceReportListModel, _serviceReportListModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_serviceReportListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        loading,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        content,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        success,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel,
            dynamic message)
        failed,
  }) {
    return success(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel,
            dynamic message)?
        failed,
  }) {
    return success?.call(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult Function(List<ServiceReportListModel> serviceReportListModel,
            dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(serviceReportListModel);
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

abstract class _Success implements ServiceReportListState {
  const factory _Success(
          final List<ServiceReportListModel> serviceReportListModel) =
      _$SuccessImpl;

  @override
  List<ServiceReportListModel> get serviceReportListModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $ServiceReportListStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<ServiceReportListModel> serviceReportListModel, dynamic message});
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$ServiceReportListStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceReportListModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == serviceReportListModel
          ? _value._serviceReportListModel
          : serviceReportListModel // ignore: cast_nullable_to_non_nullable
              as List<ServiceReportListModel>,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(
      final List<ServiceReportListModel> serviceReportListModel, this.message)
      : _serviceReportListModel = serviceReportListModel;

  final List<ServiceReportListModel> _serviceReportListModel;
  @override
  List<ServiceReportListModel> get serviceReportListModel {
    if (_serviceReportListModel is EqualUnmodifiableListView)
      return _serviceReportListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_serviceReportListModel);
  }

  @override
  final dynamic message;

  @override
  String toString() {
    return 'ServiceReportListState.failed(serviceReportListModel: $serviceReportListModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            const DeepCollectionEquality().equals(
                other._serviceReportListModel, _serviceReportListModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_serviceReportListModel),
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
            List<ServiceReportListModel> serviceReportListModel)
        loading,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        content,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel)
        success,
    required TResult Function(
            List<ServiceReportListModel> serviceReportListModel,
            dynamic message)
        failed,
  }) {
    return failed(serviceReportListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult? Function(List<ServiceReportListModel> serviceReportListModel,
            dynamic message)?
        failed,
  }) {
    return failed?.call(serviceReportListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        loading,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        content,
    TResult Function(List<ServiceReportListModel> serviceReportListModel)?
        success,
    TResult Function(List<ServiceReportListModel> serviceReportListModel,
            dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(serviceReportListModel, message);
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

abstract class _Failed implements ServiceReportListState {
  const factory _Failed(
      final List<ServiceReportListModel> serviceReportListModel,
      final dynamic message) = _$FailedImpl;

  @override
  List<ServiceReportListModel> get serviceReportListModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
