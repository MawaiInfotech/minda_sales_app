import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/event_model.dart';

part 'event_state.freezed.dart';

@freezed
class EventState with _$EventState {
  const factory EventState.loading(List<EventModel> eventModel) =_Loading;
  const factory EventState.content(List<EventModel> eventModel) =_Content;
  const factory EventState.success(List<EventModel> eventModel) =_Success;
  const factory EventState.failed(List< EventModel> eventModel, message) = _Failed;

  factory EventState.initial() => const EventState.content([]);
}
