import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/checkinout_list_model.dart';

part 'checkinout_model.g.dart';
part 'checkinout_model.freezed.dart';

@freezed
class CheckInOutModel with _$CheckInOutModel{
  const factory CheckInOutModel({
    @JsonKey(name: "type") @Default("") String type,
    @Default(<CheckInOutListModel> []) List<CheckInOutListModel> data,
  }) = _CheckInOutModel;

  factory CheckInOutModel.fromJson(Map<String, dynamic> json) => _$CheckInOutModelFromJson(json);
}