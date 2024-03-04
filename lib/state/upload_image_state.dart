import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/upload_image_model.dart';

part 'upload_image_state.freezed.dart';

@freezed
class UploadImageState with _$UploadImageState {
  const factory UploadImageState.loading(UploadImageModel uploadImageModel) = _Loading;
  const factory UploadImageState.content(UploadImageModel uploadImageModel) = _Content;
  const factory UploadImageState.success(UploadImageModel uploadImageModel, String? message) = _Success;
  const factory UploadImageState.failed( UploadImageModel uploadImageModel, String message) = _Failed;

  factory UploadImageState.initial() => const UploadImageState.content(UploadImageModel());
}