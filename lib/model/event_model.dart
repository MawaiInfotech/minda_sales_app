import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_model.g.dart';
part 'event_model.freezed.dart';

@freezed
class EventModel with _$EventModel{
  const factory EventModel({
    @JsonKey(name: "id") @Default(0) int id,
    @JsonKey(name: "time") @Default("") String time,
    @JsonKey(name: "date") @Default("") String date,
    @JsonKey(name: "title") @Default("") String title,
    @JsonKey(name: "link") @Default("") String link,
    @JsonKey(name: "status") @Default("") String status,
    @JsonKey(name: "room_id") @Default("") String roomId,
    @JsonKey(name: "room_pass") @Default("") String roomPass,
    @JsonKey(name: "time_to") @Default("") String endTime,
    @JsonKey(name: "day") @Default("") String day,
    @JsonKey(name: "image_path") @Default("") String imagePath,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) => _$EventModelFromJson(json);
}