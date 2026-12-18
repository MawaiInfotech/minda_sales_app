import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/order_history_state.dart';
import '../error/api_error.dart';

class OrderHistoryBloc extends Cubit<OrderHistoryState> {
  OrderHistoryBloc(this.orderService)
      : super(OrderHistoryState.initial());

  final OrderService orderService;

  int currentPage = 1;
  bool isLoadingMore = false;
  bool hasMoreData = true;

  String? token;
  String? userId;

  Future<void> init(String token, String userId) async {
    this.token = token;
    this.userId = userId;

    currentPage = 1;
    hasMoreData = true;

    emit(OrderHistoryState.loading([]));

    try {
      final list = await orderService.getOrderHistoryData(
        currentPage.toString(),
        token,
        userId,
      );

      hasMoreData = list.isNotEmpty;

      emit(OrderHistoryState.content(list));
    } on ApiError catch (e) {
      emit(OrderHistoryState.failed([], e.message));
    }
  }

  Future<void> loadMore() async {
    if (isLoadingMore || !hasMoreData) return;

    isLoadingMore = true;

    currentPage++;

    try {
      final newList = await orderService.getOrderHistoryData(
        currentPage.toString(),
        token!,
        userId!,
      );

      if (newList.isEmpty) {
        hasMoreData = false;
      }

      final updatedList = [
        ...state.orderHistoryModel,
        ...newList,
      ];

      emit(OrderHistoryState.content(updatedList));
    } catch (_) {}

    isLoadingMore = false;
  }
}