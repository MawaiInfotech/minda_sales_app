// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EventModel _$EventModelFromJson(Map<String, dynamic> json) {
  return _EventModel.fromJson(json);
}

/// @nodoc
mixin _$EventModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "time")
  String get time => throw _privateConstructorUsedError;
  @JsonKey(name: "date")
  String get date => throw _privateConstructorUsedError;
  @JsonKey(name: "title")
  String get title => throw _privateConstructorUsedError;
  @JsonKey(name: "link")
  String get link => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: "room_id")
  String get roomId => throw _privateConstructorUsedError;
  @JsonKey(name: "room_pass")
  String get roomPass => throw _privateConstructorUsedError;
  @JsonKey(name: "time_to")
  String get endTime => throw _privateConstructorUsedError;
  @JsonKey(name: "day")
  String get day => throw _privateConstructorUsedError;
  @JsonKey(name: "image_path")
  String get imagePath => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EventModelCopyWith<EventModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventModelCopyWith<$Res> {
  factory $EventModelCopyWith(
          EventModel value, $Res Function(EventModel) then) =
      _$EventModelCopyWithImpl<$Res, EventModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "time") String time,
      @JsonKey(name: "date") String date,
      @JsonKey(name: "title") String title,
      @JsonKey(name: "link") String link,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "room_id") String roomId,
      @JsonKey(name: "room_pass") String roomPass,
      @JsonKey(name: "time_to") String endTime,
      @JsonKey(name: "day") String day,
      @JsonKey(name: "image_path") String imagePath});
}

/// @nodoc
class _$EventModelCopyWithImpl<$Res, $Val extends EventModel>
    implements $EventModelCopyWith<$Res> {
  _$EventModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? time = null,
    Object? date = null,
    Object? title = null,
    Object? link = null,
    Object? status = null,
    Object? roomId = null,
    Object? roomPass = null,
    Object? endTime = null,
    Object? day = null,
    Object? imagePath = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      link: null == link
          ? _value.link
          : link // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as String,
      roomPass: null == roomPass
          ? _value.roomPass
          : roomPass // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EventModelImplCopyWith<$Res>
    implements $EventModelCopyWith<$Res> {
  factory _$$EventModelImplCopyWith(
          _$EventModelImpl value, $Res Function(_$EventModelImpl) then) =
      __$$EventModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "time") String time,
      @JsonKey(name: "date") String date,
      @JsonKey(name: "title") String title,
      @JsonKey(name: "link") String link,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "room_id") String roomId,
      @JsonKey(name: "room_pass") String roomPass,
      @JsonKey(name: "time_to") String endTime,
      @JsonKey(name: "day") String day,
      @JsonKey(name: "image_path") String imagePath});
}

/// @nodoc
class __$$EventModelImplCopyWithImpl<$Res>
    extends _$EventModelCopyWithImpl<$Res, _$EventModelImpl>
    implements _$$EventModelImplCopyWith<$Res> {
  __$$EventModelImplCopyWithImpl(
      _$EventModelImpl _value, $Res Function(_$EventModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? time = null,
    Object? date = null,
    Object? title = null,
    Object? link = null,
    Object? status = null,
    Object? roomId = null,
    Object? roomPass = null,
    Object? endTime = null,
    Object? day = null,
    Object? imagePath = null,
  }) {
    return _then(_$EventModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      link: null == link
          ? _value.link
          : link // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as String,
      roomPass: null == roomPass
          ? _value.roomPass
          : roomPass // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EventModelImpl implements _EventModel {
  const _$EventModelImpl(
      {@JsonKey(name: "id") this.id = 0,
      @JsonKey(name: "time") this.time = "",
      @JsonKey(name: "date") this.date = "",
      @JsonKey(name: "title") this.title = "",
      @JsonKey(name: "link") this.link = "",
      @JsonKey(name: "status") this.status = "",
      @JsonKey(name: "room_id") this.roomId = "",
      @JsonKey(name: "room_pass") this.roomPass = "",
      @JsonKey(name: "time_to") this.endTime = "",
      @JsonKey(name: "day") this.day = "",
      @JsonKey(name: "image_path") this.imagePath = ""});

  factory _$EventModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "time")
  final String time;
  @override
  @JsonKey(name: "date")
  final String date;
  @override
  @JsonKey(name: "title")
  final String title;
  @override
  @JsonKey(name: "link")
  final String link;
  @override
  @JsonKey(name: "status")
  final String status;
  @override
  @JsonKey(name: "room_id")
  final String roomId;
  @override
  @JsonKey(name: "room_pass")
  final String roomPass;
  @override
  @JsonKey(name: "time_to")
  final String endTime;
  @override
  @JsonKey(name: "day")
  final String day;
  @override
  @JsonKey(name: "image_path")
  final String imagePath;

  @override
  String toString() {
    return 'EventModel(id: $id, time: $time, date: $date, title: $title, link: $link, status: $status, roomId: $roomId, roomPass: $roomPass, endTime: $endTime, day: $day, imagePath: $imagePath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.link, link) || other.link == link) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.roomPass, roomPass) ||
                other.roomPass == roomPass) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, time, date, title, link,
      status, roomId, roomPass, endTime, day, imagePath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EventModelImplCopyWith<_$EventModelImpl> get copyWith =>
      __$$EventModelImplCopyWithImpl<_$EventModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventModelImplToJson(
      this,
    );
  }
}

abstract class _EventModel implements EventModel {
  const factory _EventModel(
      {@JsonKey(name: "id") final int id,
      @JsonKey(name: "time") final String time,
      @JsonKey(name: "date") final String date,
      @JsonKey(name: "title") final String title,
      @JsonKey(name: "link") final String link,
      @JsonKey(name: "status") final String status,
      @JsonKey(name: "room_id") final String roomId,
      @JsonKey(name: "room_pass") final String roomPass,
      @JsonKey(name: "time_to") final String endTime,
      @JsonKey(name: "day") final String day,
      @JsonKey(name: "image_path") final String imagePath}) = _$EventModelImpl;

  factory _EventModel.fromJson(Map<String, dynamic> json) =
      _$EventModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "time")
  String get time;
  @override
  @JsonKey(name: "date")
  String get date;
  @override
  @JsonKey(name: "title")
  String get title;
  @override
  @JsonKey(name: "link")
  String get link;
  @override
  @JsonKey(name: "status")
  String get status;
  @override
  @JsonKey(name: "room_id")
  String get roomId;
  @override
  @JsonKey(name: "room_pass")
  String get roomPass;
  @override
  @JsonKey(name: "time_to")
  String get endTime;
  @override
  @JsonKey(name: "day")
  String get day;
  @override
  @JsonKey(name: "image_path")
  String get imagePath;
  @override
  @JsonKey(ignore: true)
  _$$EventModelImplCopyWith<_$EventModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
