import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/popup_media_bloc.dart';
import 'package:minda_sales/model/popup_media_model.dart';
import 'package:minda_sales/pages/video_play_page.dart';
import 'package:minda_sales/state/popup_media_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/homepage_service.dart';
import '../themes/app_colors.dart';

class PopupMediaPage extends StatefulWidget {
   const PopupMediaPage(this.partId,{super.key});

  final String partId;

  @override
  State<PopupMediaPage> createState() => _PopupMediaPageState();
}

class _PopupMediaPageState extends State<PopupMediaPage> {


  late HomePageService homePageService;

  late PopupMediaBloc popupMediaBloc;

  int buttonIndex = 0;

  @override
  void initState() {
    super.initState();
    homePageService = Provider.of<HomePageService>(context, listen: false);
    popupMediaBloc =PopupMediaBloc(homePageService,);
    popupMediaBloc.init(widget.partId, "I");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("Media"),
      body: Column(
        children: [
          Padding(
              padding: EdgeInsets.symmetric(vertical: 10.dh,horizontal: 5.dw),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton(
                      onPressed: (){
                    popupMediaBloc.init(widget.partId, "I");
                    setState(() {
                      buttonIndex = 0;
                    });
                  },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonIndex == 0 ? AppColors.red : AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(5.dw),
                              bottomLeft: Radius.circular(5.dw),
                          ),
                          side:  BorderSide(color: AppColors.red)
                        )
                      ),
                      child:  Center(child: Text("Image",style: TextStyle(color: buttonIndex == 0 ? AppColors.white : AppColors.red),))),
                ),
                Expanded(
                  child: ElevatedButton(onPressed: (){
                    popupMediaBloc.init(widget.partId, "V");
                    setState(() {
                      buttonIndex = 1;
                    });
                  },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: buttonIndex == 1 ? AppColors.red : AppColors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(5.dw),
                                bottomRight: Radius.circular(5.dw),
                              ),
                              side:  BorderSide(color: AppColors.red)
                          )
                      ),
                      child:  Center(child: Text("Video",style: TextStyle(color: buttonIndex == 1 ? AppColors.white : AppColors.red),))),
                ),
              ],
            ),
          ),
          buttonIndex == 0 ? _buildImageListBody() : _buildVideoListBody()
        ],
      ),
    );
  }

  _buildImageListBody() {
    return BlocConsumer<PopupMediaBloc, PopupMediaState>(
      bloc: popupMediaBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildImageListLoading,
            content: _buildImageListContent,
            success: _buildImageListContent,
            failed: (form, __) => _buildImageListContent(form));
      },
    );
  }

  Widget _buildImageListLoading(List<PopupMediaModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildImageListContent(List<PopupMediaModel> model) {
    return Expanded(
      child: ListView.builder(
        itemCount: model.length,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            height: 400,
            padding:  EdgeInsets.all(20.dw),
            child: InkWell(
              onTap: (){
                _buildFullImage(model, index);
              },
              child: Image.network(
                model[index].image_path,
                fit: BoxFit.scaleDown,
              ),
            ),
          );
        },
      ),
    );
  }

  _buildFullImage(List<PopupMediaModel> model, int index){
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
                imageProvider:  NetworkImage(model[index].image_path,),
              )
          ),
        )
    );
  }

  _buildVideoListBody() {
    return BlocConsumer<PopupMediaBloc, PopupMediaState>(
      bloc: popupMediaBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildVideoListLoading,
            content: _buildVideoListContent,
            success: _buildVideoListContent,
            failed: (form, __) => _buildVideoListContent(form));
      },
    );
  }

  Widget _buildVideoListLoading(List<PopupMediaModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildVideoListContent(List<PopupMediaModel> model) {
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding:  EdgeInsets.all(10.dw),
          child: Card(
            margin: EdgeInsets.all(1.5.dw),
            color: AppColors.blue.shade50,
            child: Padding(
              padding: EdgeInsets.all(8.0.dw),
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/video.png",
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
                    onPressed: () async {
                      if (model[index].vidType == "F") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>   VideoPlayPage(model[index].image_path)),
                        );
                      }
                      else{
                        final url = model[index].image_path;
                        if (await canLaunchUrl(Uri.parse(url))) {
                      await launch(url);
                      } else
                      {
                      throw 'Could not launch : $url';
                      }
                    }
                    },
                    child: const Icon(Icons.play_circle),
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
