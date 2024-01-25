import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkinout_list_model.g.dart';
part 'checkinout_list_model.freezed.dart';

@freezed
class CheckInOutListModel with _$CheckInOutListModel{
  const factory CheckInOutListModel({
    @JsonKey(name: "officepunch") @Default("") String officePunch,
    @JsonKey(name: "address") @Default("") String address,
    @JsonKey(name: "p_type") @Default("") String punchType,
    @JsonKey(name: "p_type_main") @Default("") String punchTypeMain,
  }) = _CheckInOutListModel;

  factory CheckInOutListModel.fromJson(Map<String, dynamic> json) => _$CheckInOutListModelFromJson(json);
}