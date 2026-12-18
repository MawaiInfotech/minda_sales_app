import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/newletter_bloc.dart';
import 'package:minda_sales/bloc/newsletter_year_bloc.dart';
import 'package:minda_sales/model/newletter_model.dart';
import 'package:minda_sales/model/newsletter_year_model.dart';
import 'package:minda_sales/state/newletter_state.dart';
import 'package:minda_sales/state/newsletter_year_state.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../prefbox.dart';
import '../services/homepage_service.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';
import '../widgets/app_top_bar.dart';

class NewsletterPage extends StatefulWidget {
  const NewsletterPage({super.key});

  @override
  State<NewsletterPage> createState() => _NewsletterPageState();
}

class _NewsletterPageState extends State<NewsletterPage> {



  late NewletterBloc newletterBloc;
  late NewsletterYearBloc newsletterYearBloc;

//   int currentYear = DateTime.now().year;
   ValueNotifier<String> year = ValueNotifier("Filter by year");

  @override
  void initState() {
    super.initState();
    final homePageService = Provider.of<HomePageService>(context, listen: false);
    newletterBloc = NewletterBloc(homePageService);
    newletterBloc.init(token, "");
    newsletterYearBloc = NewsletterYearBloc(homePageService);
    newsletterYearBloc.init();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey.shade100,
      appBar:  const AppTopBar("Newsletter"),
      body: _buildBody()
    );
  }

  _buildBody() {
    return BlocConsumer<NewletterBloc, NewletterState>(
      bloc: newletterBloc,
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

  Widget _buildLoading(List<NewletterModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<NewletterModel> model){
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildYear(),
          _buildNewsletterList(model)
        ],
      ),
    );
  }

  _buildYear(){
    return InkWell(
      onTap: (){
        _buildYearListDialog();
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(10.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.dw),
            color: AppColors.white
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ValueListenableBuilder<String>(
              valueListenable: year,
              builder: (context, value, child) => Text(
                year.value,
                style: TextStyle(
                    color: (year.value == "Filter by year") ? AppColors.grey : AppColors.black
                ),
              ),
            ),
            const Icon(Icons.arrow_drop_down)
          ],
        ),
      ),
    );
  }

  _buildYearListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select Year",
              textAlign: TextAlign.center,
              style:
              TextStyle(fontSize: 20.dw, fontWeight: FontWeight.bold),
            ),
            content: _buildYearDropdownBody(),
            actionsPadding: EdgeInsets.symmetric(vertical: 0.dw),
            actions: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "close",
                    style: TextStyle(color: AppColors.black, fontSize: 18.dw),
                  ),
                ),
              )
            ],
          );
        });
  }

  _buildYearDropdownBody(){
    return BlocConsumer<NewsletterYearBloc, NewsletterYearState>(
      bloc: newsletterYearBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildYearLoading,
            content: _buildYearContent,
            success: _buildYearContent,
            failed: (form, __) => _buildYearContent(form));
      },
    );
  }

  Widget _buildYearLoading(NewsletterYearModel model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildYearContent(NewsletterYearModel model){
    return SizedBox(
        width: ScreenSizeConfig.getFullWidth,
       // height: 160.dw,
        child:ListView.builder(
            itemCount: model.data.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      year.value = model.data[index].toString();
                      newletterBloc.init(token, year.value);
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(5.0.dw),
                      alignment: Alignment.center,
                      width: double.infinity,

                      child: Text(model.data[index].toString(),style: TextStyle(fontSize: 15.dw),),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5.0.dw),
                    child: Divider(
                      height: 0.8.dh,
                      thickness: 1.dw,
                      color: AppColors.grey,
                    ),
                  )
                ],
              );
            })
    );
  }






  _buildNewsletterList(List<NewletterModel> model){
    return SafeArea(
      child: ListView.builder(
        itemCount: model.length,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return Card(
            margin: EdgeInsets.only(left:10.dw,right: 10.dw,top: 10.dw),
            color: AppColors.white,
            child: Padding(
              padding: EdgeInsets.all(8.0.dw),
              child: Row(
                children: [
                  InkWell(
                    onTap: (){
                      _buildFullImage(model, index);
                    },
                    child: Image.network(
                    model[index].imagePath,
                    width: 70.dw,
                    height: 50.dw,
                    fit: BoxFit.contain,
                    errorBuilder: (BuildContext context, Object exception,
                        StackTrace? stackTrace) {
                      return  Image.asset("assets/images/silcaman.jpg",width: 40.dw, height: 40.dw,scale: 2,fit: BoxFit.cover,);
                    },),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.0.dw),
                      child: Text(
                        model[index].name,
                        style: TextStyle(color: AppColors.black, fontSize: 13.dw),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        backgroundColor: AppColors.red,
                        fixedSize: Size(40.dw, 40.dh)),
                    onPressed: () async {
                      final url = model[index].pdfPath;
                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launch(url);
                      } else {
                        throw 'Could not launch : $url';
                      }
                    },
                    child: const Icon(Icons.file_download_outlined),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  _buildFullImage(List<NewletterModel> model, int index){
    return  showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          titlePadding:  EdgeInsets.all(0.dw),
          contentPadding: EdgeInsets.all(20.dw),
          insetPadding: EdgeInsets.all(20.dw),
          title: Container(
            alignment: Alignment.topRight,
            child: IconButton(
                onPressed:()
                  {
                    Navigator.pop(context);
                  },
                icon: const Icon(Icons.close)),),
              content:SizedBox(
              width: double.maxFinite,
              child: PhotoView(
                tightMode: true,
                imageProvider: NetworkImage(model[index].imagePath,),
              )
          ),
        )
    );
  }

}
