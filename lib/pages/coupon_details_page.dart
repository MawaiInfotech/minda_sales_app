import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/coupon_detail_bloc.dart';
import 'package:minda_sales/model/coupon_details_model.dart';
import 'package:minda_sales/services/coupon_service.dart';
import 'package:minda_sales/state/coupon_detail_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../services/login_service.dart';

class CouponDetailsPage extends StatefulWidget {
  const CouponDetailsPage({super.key});

  @override
  State<CouponDetailsPage> createState() => _CouponDetailsPageState();
}

class _CouponDetailsPageState extends State<CouponDetailsPage> {

  late final CouponDetailsBloc couponDetailsBloc;

  @override
  void initState() {
    super.initState();
    final loginService = Provider.of<LoginService>(context, listen: false);
    final couponService = Provider.of<CouponService>(context, listen: false);
    couponDetailsBloc = CouponDetailsBloc(couponService, loginService);
    couponDetailsBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("Coupon Details"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<CouponDetailsBloc, CouponDetailsState>(
      bloc: couponDetailsBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildLoading,
            content: _buildContent,
            success: _buildContent,
            failed: (form, __) => _buildContent(form));
      },
    );
  }

  Widget _buildLoading(List<CouponDetailsModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<CouponDetailsModel> model){
    return  SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildHeading("Entry"),
            _buildCoupon(model[0].cupon_id),
            _buildHeading("Lunch"),
            _buildCoupon(model[1].cupon_id),
            _buildHeading("Gift"),
            _buildCoupon(model[2].cupon_id),
          ],
        ),
      ),
    );
  }

  Widget _buildCoupon(String title){
    return Center(
      child: Padding(
        padding: EdgeInsets.all(8.0.dw),
        child: QrImageView(data:title,
              version: QrVersions.auto,
              size: 200.dw,
              gapless: false,
              //embeddedImage: const AssetImage('assets/images/logo.png'),
              embeddedImageStyle: QrEmbeddedImageStyle(
                size: Size(80.dw, 80.dh),
              ),),
      ),
    );
  }

  _buildHeading(String title){
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),),
    );
  }
}
