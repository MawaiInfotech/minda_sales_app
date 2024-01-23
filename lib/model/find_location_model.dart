import 'package:freezed_annotation/freezed_annotation.dart';

part 'find_location_model.g.dart';
part 'find_location_model.freezed.dart';

@freezed
class FindLocationModel with _$FindLocationModel{
  const factory FindLocationModel({
    @Default("") String address,
    @Default("") String date,
    @Default("") String time,
  }) = _FindLocationModel;

  factory FindLocationModel.fromJson(Map<String, dynamic> json) => _$FindLocationModelFromJson(json);
}