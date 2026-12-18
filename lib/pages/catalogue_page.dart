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

  final TextEditingController _searchController = TextEditingController();
  String _searchText = "";

  @override
  void initState() {
    super.initState();
    final homePageService =
        Provider.of<HomePageService>(context, listen: false);
    catalogueBloc = CatalogueBloc(homePageService);
    catalogueBloc.init();
  }

  @override
  void dispose() {
    _searchController.dispose();
    catalogueBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey.shade100,
        appBar:  const AppTopBar("Catalogue"), body: _buildBody()
    );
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
    final filteredList = catalogueModel.where((item) {
      return item.name
          .toLowerCase()
          .contains(_searchText.toLowerCase());
    }).toList();

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(10.dw),
          child: TextField(
            controller: _searchController,
            onChanged: (value) {
              setState(() {
                _searchText = value;
              });
            },
            decoration: InputDecoration(
              hintText: "Search catalogue...",
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchText.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _searchText = "";
                  });
                },
              )
                  : null,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: filteredList.isEmpty
              ? const Center(
            child: Text("No catalogue found"),
          )
              : _buildCatalogueList(filteredList),
        ),
      ],
    );
  }


  Widget _buildCatalogueList(List<CatalogueModel> catalogueModel) {
    return SafeArea(
      child: ListView.builder(
        padding: EdgeInsets.only(bottom: 10.dw),
        itemCount: catalogueModel.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.only(
              left: 10.dw,
              right: 10.dw,
              top: 10.dw,
            ),
            color: AppColors.white,
            child: Padding(
              padding: EdgeInsets.all(8.dw),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      _buildFullImage(catalogueModel, index);
                    },
                    child: Image.network(
                      catalogueModel[index].imagePath,
                      height: 40.dw,
                      width: 70.dw,
                      fit: BoxFit.fill,
                      errorBuilder: (_, __, ___) {
                        return Image.asset(
                          "assets/images/silcaman.jpg",
                          width: 40.dw,
                          height: 40.dw,
                          fit: BoxFit.cover,
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.dw),
                      child: Text(
                        catalogueModel[index].name,
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: 13.dw,
                        ),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      backgroundColor: AppColors.red,
                      fixedSize: Size(40.dw, 40.dh),
                    ),
                    onPressed: () async {
                      final url = catalogueModel[index].pdfPath;
                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launchUrl(Uri.parse(url));
                      }
                    },
                    child: const Icon(Icons.arrow_downward_outlined),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }


  Future<dynamic> _buildFullImage(List<CatalogueModel> model, int index){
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
              child: PhotoView(
                tightMode: true,
                imageProvider:  NetworkImage(model[index].imagePath,),
              )
          ),
        )
    );
  }

}
