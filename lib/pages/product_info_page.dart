import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../bloc/popup_media_bloc.dart';
import '../model/popup_media_model.dart';
import '../services/homepage_service.dart';
import '../services/login_service.dart';
import '../state/popup_media_state.dart';
import '../themes/app_colors.dart';

class ProductInfoPage extends StatefulWidget {
  const ProductInfoPage(this.partId,{super.key});

  final String partId;
  @override
  State<ProductInfoPage> createState() => _ProductInfoPageState();
}

class _ProductInfoPageState extends State<ProductInfoPage> {

  late LoginService loginService;

  late HomePageService homePageService;

  late PopupMediaBloc popupMediaBloc;



  @override
  void initState() {
    super.initState();
    loginService = Provider.of<LoginService>(context, listen: false);
    homePageService = Provider.of<HomePageService>(context, listen: false);
    popupMediaBloc =PopupMediaBloc(homePageService, loginService);
    popupMediaBloc.init(widget.partId, "IN");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar("Information"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<PopupMediaBloc, PopupMediaState>(
      bloc: popupMediaBloc,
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

  Widget _buildLoading(List<PopupMediaModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<PopupMediaModel> model) {
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        //print(model[index].image_path);
        return Padding(
          padding:  EdgeInsets.all(10.dw),
          child: Card(
            margin: EdgeInsets.all(1.5.dw),
            color: AppColors.grey.shade50,
            child: Padding(
              padding: EdgeInsets.all(8.0.dw),
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/pdf.png",
                    width: 50.dw,
                    height: 50.dw,
                    fit: BoxFit.cover,
                    errorBuilder: (BuildContext context, Object exception,
                        StackTrace? stackTrace) {
                      return  Image.asset("assets/images/silcaman.jpg",width: 40.dw, height: 40.dw,scale: 2,fit: BoxFit.cover,);
                    },),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.0.dw),
                      child: Text(
                        model[index].name,
                        style: TextStyle(color: AppColors.black, fontSize: 15.dw),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        backgroundColor: AppColors.red,
                        fixedSize: Size(40.dw, 40.dh)),
                    onPressed: () async  {
                      final url = model[index].image_path;
                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launch(url);
                      } else {
                        throw 'Could not launch : $url';
                      }
                    },
                    child: const Icon(Icons.arrow_downward_outlined),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

}
