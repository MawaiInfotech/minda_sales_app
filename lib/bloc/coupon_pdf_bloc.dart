import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/coupon_service.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/state/complain_subtype_state.dart';
import 'package:minda_sales/state/coupon_pdf_state.dart';
import '../error/api_error.dart';

class CouponPdfBloc extends Cubit<CouponPdfState> {
  CouponPdfBloc(this.couponService)
      : super(CouponPdfState.initial());

  final CouponService couponService;

  Future<void> init() async {
    emit(CouponPdfState.loading(state.couponPdfDownloadModel));
    try {
      final pdf = await couponService.downloadCouponPdf(token,userCode);
      emit(CouponPdfState.content(pdf!));
    } on ApiError catch (error) {
      emit(CouponPdfState.failed(
          state.couponPdfDownloadModel, error.message));
    }
  }
}