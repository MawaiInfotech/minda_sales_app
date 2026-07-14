// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_service_report_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SubmitServiceReportState {
  SubmitServiceReportModel get submitServiceReportModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        loading,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        content,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)
        success,
    required TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult? Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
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
  $SubmitServiceReportStateCopyWith<SubmitServiceReportState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmitServiceReportStateCopyWith<$Res> {
  factory $SubmitServiceReportStateCopyWith(SubmitServiceReportState value,
          $Res Function(SubmitServiceReportState) then) =
      _$SubmitServiceReportStateCopyWithImpl<$Res, SubmitServiceReportState>;
  @useResult
  $Res call({SubmitServiceReportModel submitServiceReportModel});

  $SubmitServiceReportModelCopyWith<$Res> get submitServiceReportModel;
}

/// @nodoc
class _$SubmitServiceReportStateCopyWithImpl<$Res,
        $Val extends SubmitServiceReportState>
    implements $SubmitServiceReportStateCopyWith<$Res> {
  _$SubmitServiceReportStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitServiceReportModel = null,
  }) {
    return _then(_value.copyWith(
      submitServiceReportModel: null == submitServiceReportModel
          ? _value.submitServiceReportModel
          : submitServiceReportModel // ignore: cast_nullable_to_non_nullable
              as SubmitServiceReportModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SubmitServiceReportModelCopyWith<$Res> get submitServiceReportModel {
    return $SubmitServiceReportModelCopyWith<$Res>(
        _value.submitServiceReportModel, (value) {
      return _then(_value.copyWith(submitServiceReportModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $SubmitServiceReportStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SubmitServiceReportModel submitServiceReportModel});

  @override
  $SubmitServiceReportModelCopyWith<$Res> get submitServiceReportModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$SubmitServiceReportStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitServiceReportModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == submitServiceReportModel
          ? _value.submitServiceReportModel
          : submitServiceReportModel // ignore: cast_nullable_to_non_nullable
              as SubmitServiceReportModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.submitServiceReportModel);

  @override
  final SubmitServiceReportModel submitServiceReportModel;

  @override
  String toString() {
    return 'SubmitServiceReportState.loading(submitServiceReportModel: $submitServiceReportModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(
                    other.submitServiceReportModel, submitServiceReportModel) ||
                other.submitServiceReportModel == submitServiceReportModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, submitServiceReportModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        loading,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        content,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)
        success,
    required TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)
        failed,
  }) {
    return loading(submitServiceReportModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult? Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
        failed,
  }) {
    return loading?.call(submitServiceReportModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(submitServiceReportModel);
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

abstract class _Loading implements SubmitServiceReportState {
  const factory _Loading(
      final SubmitServiceReportModel submitServiceReportModel) = _$LoadingImpl;

  @override
  SubmitServiceReportModel get submitServiceReportModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $SubmitServiceReportStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SubmitServiceReportModel submitServiceReportModel});

  @override
  $SubmitServiceReportModelCopyWith<$Res> get submitServiceReportModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$SubmitServiceReportStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitServiceReportModel = null,
  }) {
    return _then(_$ContentImpl(
      null == submitServiceReportModel
          ? _value.submitServiceReportModel
          : submitServiceReportModel // ignore: cast_nullable_to_non_nullable
              as SubmitServiceReportModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.submitServiceReportModel);

  @override
  final SubmitServiceReportModel submitServiceReportModel;

  @override
  String toString() {
    return 'SubmitServiceReportState.content(submitServiceReportModel: $submitServiceReportModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(
                    other.submitServiceReportModel, submitServiceReportModel) ||
                other.submitServiceReportModel == submitServiceReportModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, submitServiceReportModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        loading,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        content,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)
        success,
    required TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)
        failed,
  }) {
    return content(submitServiceReportModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult? Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
        failed,
  }) {
    return content?.call(submitServiceReportModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(submitServiceReportModel);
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

abstract class _Content implements SubmitServiceReportState {
  const factory _Content(
      final SubmitServiceReportModel submitServiceReportModel) = _$ContentImpl;

  @override
  SubmitServiceReportModel get submitServiceReportModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $SubmitServiceReportStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {SubmitServiceReportModel submitServiceReportModel,
      String? message,
      int? id,
      String? mobileNo});

  @override
  $SubmitServiceReportModelCopyWith<$Res> get submitServiceReportModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$SubmitServiceReportStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitServiceReportModel = null,
    Object? message = freezed,
    Object? id = freezed,
    Object? mobileNo = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == submitServiceReportModel
          ? _value.submitServiceReportModel
          : submitServiceReportModel // ignore: cast_nullable_to_non_nullable
              as SubmitServiceReportModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      freezed == mobileNo
          ? _value.mobileNo
          : mobileNo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(
      this.submitServiceReportModel, this.message, this.id, this.mobileNo);

  @override
  final SubmitServiceReportModel submitServiceReportModel;
  @override
  final String? message;
  @override
  final int? id;
  @override
  final String? mobileNo;

  @override
  String toString() {
    return 'SubmitServiceReportState.success(submitServiceReportModel: $submitServiceReportModel, message: $message, id: $id, mobileNo: $mobileNo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(
                    other.submitServiceReportModel, submitServiceReportModel) ||
                other.submitServiceReportModel == submitServiceReportModel) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mobileNo, mobileNo) ||
                other.mobileNo == mobileNo));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, submitServiceReportModel, message, id, mobileNo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        loading,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        content,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)
        success,
    required TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)
        failed,
  }) {
    return success(submitServiceReportModel, message, id, mobileNo);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult? Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
        failed,
  }) {
    return success?.call(submitServiceReportModel, message, id, mobileNo);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(submitServiceReportModel, message, id, mobileNo);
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

abstract class _Success implements SubmitServiceReportState {
  const factory _Success(
      final SubmitServiceReportModel submitServiceReportModel,
      final String? message,
      final int? id,
      final String? mobileNo) = _$SuccessImpl;

  @override
  SubmitServiceReportModel get submitServiceReportModel;
  String? get message;
  int? get id;
  String? get mobileNo;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $SubmitServiceReportStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {SubmitServiceReportModel submitServiceReportModel, String message});

  @override
  $SubmitServiceReportModelCopyWith<$Res> get submitServiceReportModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$SubmitServiceReportStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? submitServiceReportModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == submitServiceReportModel
          ? _value.submitServiceReportModel
          : submitServiceReportModel // ignore: cast_nullable_to_non_nullable
              as SubmitServiceReportModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.submitServiceReportModel, this.message);

  @override
  final SubmitServiceReportModel submitServiceReportModel;
  @override
  final String message;

  @override
  String toString() {
    return 'SubmitServiceReportState.failed(submitServiceReportModel: $submitServiceReportModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(
                    other.submitServiceReportModel, submitServiceReportModel) ||
                other.submitServiceReportModel == submitServiceReportModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, submitServiceReportModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        loading,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel)
        content,
    required TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)
        success,
    required TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)
        failed,
  }) {
    return failed(submitServiceReportModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult? Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult? Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
        failed,
  }) {
    return failed?.call(submitServiceReportModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        loading,
    TResult Function(SubmitServiceReportModel submitServiceReportModel)?
        content,
    TResult Function(SubmitServiceReportModel submitServiceReportModel,
            String? message, int? id, String? mobileNo)?
        success,
    TResult Function(
            SubmitServiceReportModel submitServiceReportModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(submitServiceReportModel, message);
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

abstract class _Failed implements SubmitServiceReportState {
  const factory _Failed(final SubmitServiceReportModel submitServiceReportModel,
      final String message) = _$FailedImpl;

  @override
  SubmitServiceReportModel get submitServiceReportModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
