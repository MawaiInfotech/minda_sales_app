import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/catalogue_bloc.dart';
import 'package:minda_sales/model/catalogue_model.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/catalogue_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class CataloguePage extends StatefulWidget {
  const CataloguePage({super.key});

  @override
  State<CataloguePage> createState() => _CataloguePageState();
}

class _CataloguePageState extends State<CataloguePage> {


  late CatalogueBloc catalogueBloc;

  @override
  void initState() {
    super.initState();
    final homePageService =
        Provider.of<HomePageService>(context, listen: false);
    catalogueBloc = CatalogueBloc(homePageService);
    catalogueBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: const AppTopBar(), body: _buildBody());
  }

  _buildBody() {
    return BlocConsumer<CatalogueBloc, CatalogueState>(
      bloc: catalogueBloc,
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

  Widget _buildLoading(List<CatalogueModel> catalogueModel) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<CatalogueModel> catalogueModel) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeadingText("Catalogue"),
          _buildCatalogueList(catalogueModel)
        ],
      ),
    );
  }

  _buildHeadingText(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw,),
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [AppColors.blue, AppColors.orangeShade300])),
        child: Padding(
          padding: EdgeInsets.all(8.0.dw),
          child: Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
          ),
        ),
      ),
    );
  }

  _buildCatalogueList(List<CatalogueModel> catalogueModel) {
    return ListView.builder(
      itemCount: catalogueModel.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Container(
          width: ScreenSizeConfig.getFullWidth,
          margin: EdgeInsets.all(10.dw),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.dw),
              gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [AppColors.blue, AppColors.orangeShade300])),
          child: Card(
            margin: EdgeInsets.all(1.5.dw),
            color: AppColors.grey.shade100,
            child: Padding(
              padding: EdgeInsets.all(8.0.dw),
              child: Row(
                children: [
                  InkWell(
                    onTap: (){
                      _buildFullImage(catalogueModel, index);
                    },
                    child: Image.network(
                      catalogueModel[index].imagePath,
                      height: 40.dw,
                      width: 70.dw,
                      fit: BoxFit.cover,
                        errorBuilder: (BuildContext context, Object exception,
                            StackTrace? stackTrace) {
                          return  Image.asset("assets/images/silcaman.jpg",width: 40.dw, height: 40.dw,scale: 2,fit: BoxFit.cover,);
                        }
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.0.dw),
                      child: Text(
                        catalogueModel[index].name,
                        style:
                            TextStyle(color: AppColors.black, fontSize: 13.dw),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        backgroundColor: AppColors.blue,
                        fixedSize: Size(40.dw, 40.dh)
                    ),
                    onPressed: () async {
                      final url = catalogueModel[index].pdfPath;
                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launch(url);
                      } else {
                        throw 'Could not launch : $url';
                      }
                    },
                    child: const Icon(Icons.arrow_downward_outlined)
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }


  _buildFullImage(List<CatalogueModel> model, int index){
    return  showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          titlePadding:  EdgeInsets.all(0.dw),
          contentPadding: EdgeInsets.all(20.dw),
          insetPadding: EdgeInsets.all(20.dw),
          title: Container(
            alignment: Alignment.topRight,
            child: IconButton(onPressed:(){
              Navigator.pop(context);
            }, icon: const Icon(Icons.close)),),
          content:SizedBox(
              width: double.maxFinite,
              //height: double.maxFinite,
              child: PhotoView(
                tightMode: true,
                imageProvider:  NetworkImage(model[index].imagePath,),
              )
          ),
        )
    );
  }

}
