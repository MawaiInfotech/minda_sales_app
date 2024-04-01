import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/popup_detail_bloc.dart';
import 'package:minda_sales/model/popup_detail_model.dart';
import 'package:minda_sales/pages/brochure_page.dart';
import 'package:minda_sales/pages/popup_media_page.dart';
import 'package:minda_sales/pages/product_info_page.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/popup_detail_state.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';

class PopupDetailsPage extends StatefulWidget {
   PopupDetailsPage({super.key,required this.partNo});

   String partNo;

  @override
  State<PopupDetailsPage> createState() => _PopupDetailsPageState();
}

class _PopupDetailsPageState extends State<PopupDetailsPage> with SingleTickerProviderStateMixin {

  late TabController _tabController;

  late LoginService loginService;
  late HomePageService homePageService;
  late PopUpDetailBloc popUpDetailBloc;

 // int lenth = 2;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
     homePageService = Provider.of<HomePageService>(context, listen: false);
     loginService = Provider.of<LoginService>(context, listen: false);
     popUpDetailBloc = PopUpDetailBloc(homePageService, loginService);
     popUpDetailBloc.init(widget.partNo);

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar:  AppTopBar("Details"),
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

  Widget _buildContent(PopUpDetailModel model){
    return Column(
      children: [
        _buildImage(model),
        _buildHeaderText(model),
        _buildEnlargeText(model),
        Padding(
          padding:  EdgeInsets.symmetric(vertical: 10.0.dw,horizontal: 15.dw),
          child:  Row(
            children: [
              const Expanded(flex:1,child: Text("Part number")),
              Expanded(flex:2,child: Text(model.partNo,style: const TextStyle(color: Colors.orange),)),
            ],
          ),
        ),
        if(model.productType != "KEYS")
        Padding(
          padding:  EdgeInsets.symmetric(vertical: 10.0.dw,horizontal: 15.dw),
          child:  Row(
            children: [
              const Expanded(flex:1,child: Text("Billing Price")),
              Expanded(flex:2,child: Text("INR ${model.mainPrice} + GST(per piece)",style: const TextStyle(color: Colors.orange),)),
            ],
          ),
        ),
        TabBar(
          unselectedLabelColor: AppColors.black,
          labelColor: AppColors.black,
          labelStyle: const TextStyle(
              fontWeight: FontWeight.bold
          ),
          tabs:  [
            Tab(
              text: "DETAILS",
            ),
            if(model.productType != "KEYS")
              Tab(
              text: "OTHER",
            )
          ],
          controller: _tabController,
          indicatorSize: TabBarIndicatorSize.tab,
        ),
        Expanded(
          child: TabBarView(
         //   physics: NeverScrollableScrollPhysics(),
            controller: _tabController,
            children: [
              Padding(
                padding:  EdgeInsets.all(10.0.dw),
                child:  Text(model.description,style: const TextStyle(color: AppColors.black),),
              ),
              if(model.productType != "KEYS")
              Padding(padding: EdgeInsets.all(10.dw),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>   ProductInfoPage(model.partId.toString())),
                        );
                      },
                      child: Column(
                        children: [
                          Image.asset("assets/images/info.png",scale: 8,),
                          Padding(
                            padding:  EdgeInsets.symmetric(vertical: 8.0.dh),
                            child: const Text("Information"),
                          )
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>   PopupMediaPage(model.partId.toString())),
                        );
                      },
                      child: Column(
                        children: [
                          Image.asset("assets/images/media.png",scale: 8,),
                          Padding(
                            padding:  EdgeInsets.symmetric(vertical: 8.0.dw),
                            child: const Text("Media"),
                          )
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>   BrochurePage(model.partId.toString())),
                        );
                      },
                      child: Column(
                        children: [
                          Image.asset("assets/images/brochure.png",scale: 8,),
                          Padding(
                            padding:  EdgeInsets.symmetric(vertical: 8.0.dw),
                            child: const Text("Brochure"),
                          )
                        ],
                      ),
                    )
                  ],),)
            ],
          ),
        ),
      ],
    );
  }

  _buildImage(PopUpDetailModel model){
    return InkWell(
      onTap: (){
      //  _buildFullImage();
      },
      child: Container(
          height: 250.dh,
        padding:  EdgeInsets.all(8.0.dw),
        child: Image.network(model.image,fit: BoxFit.fill,),
      ),
    );
  }

  _buildEnlargeText(PopUpDetailModel model){
    return  TextButton(
      onPressed: () {
        _buildFullImage(model);
      },
      child: const Text("Click to enlarge",
      ),
    );
  }

  _buildFullImage(PopUpDetailModel model){
    return  showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        titlePadding:  EdgeInsets.all(0.dw),
        contentPadding: EdgeInsets.all(20.dw),
        insetPadding: EdgeInsets.all(20.dw),
        title: Container(
          alignment: Alignment.topRight,
          child: IconButton(
            onPressed:(){
            Navigator.pop(context);
          },
            icon: const Icon(Icons.close),
          ),
        ),
        content:SizedBox(
          width: double.maxFinite,
          //height: double.maxFinite,
          child: PhotoView(
            tightMode: true,
            imageProvider:  NetworkImage(model.image,),
          )
        ),
      )
    );
  }

  _buildHeaderText(PopUpDetailModel model){
    return Padding(
      padding:  EdgeInsets.all(8.0.dw),
      child: Text(model.partNo,style: TextStyle(
        fontSize: 22.dw,
        fontWeight: FontWeight.bold
      ),),
    );
  }
}
