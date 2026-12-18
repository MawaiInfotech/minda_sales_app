import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/banner_model.dart';
import 'package:minda_sales/model/home_data_model.dart';
import 'package:minda_sales/model/video_banner_model.dart';

part 'dashboard_model.g.dart';
part 'dashboard_model.freezed.dart';

@freezed
class DashboardModel with _$DashboardModel{
  const factory DashboardModel({
    @JsonKey(name: "userstatus") @Default("") String userStatus,
    @Default(<HomeDataModel> []) List<HomeDataModel> data,
    @Default(<BannerModel> []) List<BannerModel> banner_data,
    @Default(<VideoBannerModel> []) List<VideoBannerModel> videobanner,

  }) = _DashboardModel;

  factory DashboardModel.fromJson(Map<String, dynamic> json) => _$DashboardModelFromJson(json);
}