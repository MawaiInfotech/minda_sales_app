import 'package:freezed_annotation/freezed_annotation.dart';

part 'addwishlist_model.g.dart';
part 'addwishlist_model.freezed.dart';

@freezed
class AddWislistModel with _$AddWislistModel{
  const factory AddWislistModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _AddWislistModel;

  factory AddWislistModel.fromJson(Map<String, dynamic> json) => _$AddWislistModelFromJson(json);
}