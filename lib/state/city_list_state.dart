import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/city_list_model.dart';

part 'city_list_state.freezed.dart';

@freezed
class CityListState with _$CityListState {
  const factory CityListState.loading(List<CityListModel> cityListModel) =_Loading;
  const factory CityListState.content(List<CityListModel> cityListModel) =_Content;
  const factory CityListState.success(List<CityListModel> cityListModel) =_Success;
  const factory CityListState.failed(List <CityListModel> cityListModel, message) = _Failed;

  factory CityListState.initial() => const CityListState.content([]);
}
