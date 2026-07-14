// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_report_view_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ServiceReportViewState {
  ServiceReportListModel get serviceReportListModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ServiceReportListModel serviceReportListModel)
        loading,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        content,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        success,
    required TResult Function(
            ServiceReportListModel serviceReportListModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult? Function(ServiceReportListModel serviceReportListModel)? content,
    TResult? Function(ServiceReportListModel serviceReportListModel)? success,
    TResult? Function(
            ServiceReportListModel serviceReportListModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult Function(ServiceReportListModel serviceReportListModel)? content,
    TResult Function(ServiceReportListModel serviceReportListModel)? success,
    TResult Function(
            ServiceReportListModel serviceReportListModel, String message)?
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
  $ServiceReportViewStateCopyWith<ServiceReportViewState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceReportViewStateCopyWith<$Res> {
  factory $ServiceReportViewStateCopyWith(ServiceReportViewState value,
          $Res Function(ServiceReportViewState) then) =
      _$ServiceReportViewStateCopyWithImpl<$Res, ServiceReportViewState>;
  @useResult
  $Res call({ServiceReportListModel serviceReportListModel});

  $ServiceReportListModelCopyWith<$Res> get serviceReportListModel;
}

/// @nodoc
class _$ServiceReportViewStateCopyWithImpl<$Res,
        $Val extends ServiceReportViewState>
    implements $ServiceReportViewStateCopyWith<$Res> {
  _$ServiceReportViewStateCopyWithImpl(this._value, this._then);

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
              as ServiceReportListModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ServiceReportListModelCopyWith<$Res> get serviceReportListModel {
    return $ServiceReportListModelCopyWith<$Res>(_value.serviceReportListModel,
        (value) {
      return _then(_value.copyWith(serviceReportListModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $ServiceReportViewStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ServiceReportListModel serviceReportListModel});

  @override
  $ServiceReportListModelCopyWith<$Res> get serviceReportListModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$ServiceReportViewStateCopyWithImpl<$Res, _$LoadingImpl>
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
          ? _value.serviceReportListModel
          : serviceReportListModel // ignore: cast_nullable_to_non_nullable
              as ServiceReportListModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.serviceReportListModel);

  @override
  final ServiceReportListModel serviceReportListModel;

  @override
  String toString() {
    return 'ServiceReportViewState.loading(serviceReportListModel: $serviceReportListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.serviceReportListModel, serviceReportListModel) ||
                other.serviceReportListModel == serviceReportListModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, serviceReportListModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ServiceReportListModel serviceReportListModel)
        loading,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        content,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        success,
    required TResult Function(
            ServiceReportListModel serviceReportListModel, String message)
        failed,
  }) {
    return loading(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult? Function(ServiceReportListModel serviceReportListModel)? content,
    TResult? Function(ServiceReportListModel serviceReportListModel)? success,
    TResult? Function(
            ServiceReportListModel serviceReportListModel, String message)?
        failed,
  }) {
    return loading?.call(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult Function(ServiceReportListModel serviceReportListModel)? content,
    TResult Function(ServiceReportListModel serviceReportListModel)? success,
    TResult Function(
            ServiceReportListModel serviceReportListModel, String message)?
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

abstract class _Loading implements ServiceReportViewState {
  const factory _Loading(final ServiceReportListModel serviceReportListModel) =
      _$LoadingImpl;

  @override
  ServiceReportListModel get serviceReportListModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $ServiceReportViewStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ServiceReportListModel serviceReportListModel});

  @override
  $ServiceReportListModelCopyWith<$Res> get serviceReportListModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ServiceReportViewStateCopyWithImpl<$Res, _$ContentImpl>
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
          ? _value.serviceReportListModel
          : serviceReportListModel // ignore: cast_nullable_to_non_nullable
              as ServiceReportListModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.serviceReportListModel);

  @override
  final ServiceReportListModel serviceReportListModel;

  @override
  String toString() {
    return 'ServiceReportViewState.content(serviceReportListModel: $serviceReportListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.serviceReportListModel, serviceReportListModel) ||
                other.serviceReportListModel == serviceReportListModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, serviceReportListModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ServiceReportListModel serviceReportListModel)
        loading,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        content,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        success,
    required TResult Function(
            ServiceReportListModel serviceReportListModel, String message)
        failed,
  }) {
    return content(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult? Function(ServiceReportListModel serviceReportListModel)? content,
    TResult? Function(ServiceReportListModel serviceReportListModel)? success,
    TResult? Function(
            ServiceReportListModel serviceReportListModel, String message)?
        failed,
  }) {
    return content?.call(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult Function(ServiceReportListModel serviceReportListModel)? content,
    TResult Function(ServiceReportListModel serviceReportListModel)? success,
    TResult Function(
            ServiceReportListModel serviceReportListModel, String message)?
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

abstract class _Content implements ServiceReportViewState {
  const factory _Content(final ServiceReportListModel serviceReportListModel) =
      _$ContentImpl;

  @override
  ServiceReportListModel get serviceReportListModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $ServiceReportViewStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ServiceReportListModel serviceReportListModel});

  @override
  $ServiceReportListModelCopyWith<$Res> get serviceReportListModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$ServiceReportViewStateCopyWithImpl<$Res, _$SuccessImpl>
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
          ? _value.serviceReportListModel
          : serviceReportListModel // ignore: cast_nullable_to_non_nullable
              as ServiceReportListModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.serviceReportListModel);

  @override
  final ServiceReportListModel serviceReportListModel;

  @override
  String toString() {
    return 'ServiceReportViewState.success(serviceReportListModel: $serviceReportListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.serviceReportListModel, serviceReportListModel) ||
                other.serviceReportListModel == serviceReportListModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, serviceReportListModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ServiceReportListModel serviceReportListModel)
        loading,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        content,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        success,
    required TResult Function(
            ServiceReportListModel serviceReportListModel, String message)
        failed,
  }) {
    return success(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult? Function(ServiceReportListModel serviceReportListModel)? content,
    TResult? Function(ServiceReportListModel serviceReportListModel)? success,
    TResult? Function(
            ServiceReportListModel serviceReportListModel, String message)?
        failed,
  }) {
    return success?.call(serviceReportListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult Function(ServiceReportListModel serviceReportListModel)? content,
    TResult Function(ServiceReportListModel serviceReportListModel)? success,
    TResult Function(
            ServiceReportListModel serviceReportListModel, String message)?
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

abstract class _Success implements ServiceReportViewState {
  const factory _Success(final ServiceReportListModel serviceReportListModel) =
      _$SuccessImpl;

  @override
  ServiceReportListModel get serviceReportListModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $ServiceReportViewStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ServiceReportListModel serviceReportListModel, String message});

  @override
  $ServiceReportListModelCopyWith<$Res> get serviceReportListModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$ServiceReportViewStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceReportListModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == serviceReportListModel
          ? _value.serviceReportListModel
          : serviceReportListModel // ignore: cast_nullable_to_non_nullable
              as ServiceReportListModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.serviceReportListModel, this.message);

  @override
  final ServiceReportListModel serviceReportListModel;
  @override
  final String message;

  @override
  String toString() {
    return 'ServiceReportViewState.failed(serviceReportListModel: $serviceReportListModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.serviceReportListModel, serviceReportListModel) ||
                other.serviceReportListModel == serviceReportListModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, serviceReportListModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ServiceReportListModel serviceReportListModel)
        loading,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        content,
    required TResult Function(ServiceReportListModel serviceReportListModel)
        success,
    required TResult Function(
            ServiceReportListModel serviceReportListModel, String message)
        failed,
  }) {
    return failed(serviceReportListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult? Function(ServiceReportListModel serviceReportListModel)? content,
    TResult? Function(ServiceReportListModel serviceReportListModel)? success,
    TResult? Function(
            ServiceReportListModel serviceReportListModel, String message)?
        failed,
  }) {
    return failed?.call(serviceReportListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ServiceReportListModel serviceReportListModel)? loading,
    TResult Function(ServiceReportListModel serviceReportListModel)? content,
    TResult Function(ServiceReportListModel serviceReportListModel)? success,
    TResult Function(
            ServiceReportListModel serviceReportListModel, String message)?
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

abstract class _Failed implements ServiceReportViewState {
  const factory _Failed(final ServiceReportListModel serviceReportListModel,
      final String message) = _$FailedImpl;

  @override
  ServiceReportListModel get serviceReportListModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
