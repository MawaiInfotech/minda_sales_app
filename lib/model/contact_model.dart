import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_model.g.dart';
part 'contact_model.freezed.dart';

@freezed
class ContactModel with _$ContactModel{
  const factory ContactModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default("") String address,
    @Default("") String telephone,
    @Default("") String mob,
    @Default("") String email,
    @Default("") String fb_link,
    @Default("") String youtube_link,
    @Default("") String twiter_link,
    @Default("") String insta_link,
    @Default("") String indeed_link,
    @Default("") String image_big,
    @Default("") String marque,
  }) = _ContactModel;

  factory ContactModel.fromJson(Map<String, dynamic> json) => _$ContactModelFromJson(json);
}