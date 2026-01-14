import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/popup_detail_bloc.dart';
import 'package:minda_sales/model/popup_detail_model.dart';
import 'package:minda_sales/pages/brochure_page.dart';
import 'package:minda_sales/pages/popup_media_page.dart';
import 'package:minda_sales/pages/product_info_page.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/popup_detail_state.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';

import '../bloc/addwishtlist_bloc.dart';
import '../services/wishlist_service.dart';

class PopupDetailsPage extends StatefulWidget {
  const PopupDetailsPage({super.key, required this.partNo, required this.custCode});

  final String partNo;
  final String custCode;

  @override
  State<PopupDetailsPage> createState() => _PopupDetailsPageState();
}

class _PopupDetailsPageState extends State<PopupDetailsPage>
    with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
      duration: const Duration(milliseconds: 200), vsync: this, value: 1.0);

  late TabController _tabController;

  late HomePageService homePageService;

  late WishlistService wishlistService;

  late PopUpDetailBloc popUpDetailBloc;

  late AddWislistBloc addWislistBloc;

  bool isFavourite = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    homePageService = Provider.of<HomePageService>(context, listen: false);
    wishlistService = Provider.of<WishlistService>(context, listen: false);
    addWislistBloc = AddWislistBloc(wishlistService);
    popUpDetailBloc = PopUpDetailBloc(homePageService);
    popUpDetailBloc.init(widget.partNo,widget.custCode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const AppTopBar("Details"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<PopUpDetailBloc, PopUpDetailState>(
      bloc: popUpDetailBloc,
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

  Widget _buildLoading(PopUpDetailModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(PopUpDetailModel model) {

    return Column(
      children: [
        _buildImage(model),
        //  _buildHeaderText(model),
        _buildEnlargeText(model),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.0.dw, horizontal: 15.dw),
          child: Row(
            children: [
              const Expanded(flex: 1, child: Text("Part number")),
              Expanded(
                  flex: 2,
                  child: Text(
                    model.partNo,
                    style: TextStyle(color: AppColors.red),
                  )),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.0.dw, horizontal: 15.dw),
          child: Row(
            children: [
              const Expanded(flex: 1, child: Text("Billing Price")),
              Expanded(
                  flex: 2,
                  child: Text(
                    "INR ${model.mainPrice} + GST(per piece)",
                    style: TextStyle(color: AppColors.red),
                  )),
            ],
          ),
        ),
        TabBar(
          unselectedLabelColor: AppColors.black,
          labelColor: AppColors.black,
          indicatorPadding: EdgeInsets.symmetric(
              horizontal: model.productType != "KEYS" ? 0.dw : 100.dw),
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: [
            const Tab(
              text: "DETAILS",
            ),
            if (model.productType != "KEYS")
              const Tab(
                text: "OTHER",
              )
          ],
          controller: _tabController,
          indicatorSize: TabBarIndicatorSize.tab,
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              Padding(
                padding: EdgeInsets.all(10.0.dw),
                child: Text(
                  model.description,
                  style: const TextStyle(color: AppColors.black),
                ),
              ),
              if (model.productType != "KEYS")
                Padding(
                  padding: EdgeInsets.all(10.dw),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    ProductInfoPage(model.partId.toString())),
                          );
                        },
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/info.png",
                              scale: 8,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0.dh),
                              child: const Text("Information"),
                            )
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    PopupMediaPage(model.partId.toString())),
                          );
                        },
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/media.png",
                              scale: 8,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0.dw),
                              child: const Text("Media"),
                            )
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    BrochurePage(model.partId.toString())),
                          );
                        },
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/brochure.png",
                              scale: 8,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0.dw),
                              child: const Text("Brochure"),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  _buildImage(PopUpDetailModel model) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Container(
            height: 300.dh,
            alignment: Alignment.center,
            padding: EdgeInsets.all(8.0.dw),
            child: Image.network(
              model.image,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
              right: 50.dw,
              top: 10.dh,
              child: InkWell(
                onTap: () {
                  setState(() {
                    isFavourite = !isFavourite;
                  });
                  _controller.reverse().then((value) => _controller.forward());
                },
                child: Container(
                  height: 55.dw,
                  width: 55.dw,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: isFavourite ? AppColors.red : AppColors.grey)),
                  child: ScaleTransition(
                      scale: Tween(begin: 0.7, end: 1.0).animate(
                        CurvedAnimation(
                            parent: _controller, curve: Curves.easeInOut),
                      ),
                      child: Icon(
                        isFavourite ? Icons.favorite : Icons.favorite_border,
                        size: 30.dw,
                        color: isFavourite ? AppColors.red : AppColors.grey,
                      )),
                ),
              ))
        ],
      ),
    );
  }

  _buildEnlargeText(PopUpDetailModel model) {
    return TextButton(
      onPressed: () {
        _buildFullImage(model);
      },
      child: const Text(
        "Click to enlarge",
      ),
    );
  }

  _buildFullImage(PopUpDetailModel model) {
    return showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
              titlePadding: EdgeInsets.all(0.dw),
              contentPadding: EdgeInsets.all(20.dw),
              insetPadding: EdgeInsets.all(20.dw),
              title: Container(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
              content: SizedBox(
                  width: double.maxFinite,
                  child: PhotoView(
                    tightMode: true,
                    imageProvider: NetworkImage(
                      model.image,
                    ),
                  )),
            ));
  }
}
