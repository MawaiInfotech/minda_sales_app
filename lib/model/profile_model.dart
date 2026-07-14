import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_model.g.dart';
part 'profile_model.freezed.dart';

@freezed
class ProfileModel with _$ProfileModel{
  const factory ProfileModel({
    @Default("") String user_name,
    @Default("") String email_id,
    @Default("") String mob_no,
    @Default("") String img,
    @Default("") String user_type,
    @Default("") String designation,
    @Default("") String reportmane_empid,
    @Default("") String address,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);
}