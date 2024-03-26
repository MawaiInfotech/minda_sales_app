import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/popup_media_bloc.dart';
import 'package:minda_sales/model/popup_media_model.dart';
import 'package:minda_sales/pages/video_play_page.dart';
import 'package:minda_sales/state/popup_media_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../services/homepage_service.dart';
import '../services/login_service.dart';
import '../themes/app_colors.dart';

class PopupMediaPage extends StatefulWidget {
   PopupMediaPage(this.partId,{super.key});

  String partId;

  @override
  State<PopupMediaPage> createState() => _PopupMediaPageState();
}

class _PopupMediaPageState extends State<PopupMediaPage> {

  late LoginService loginService;

  late HomePageService homePageService;

  late PopupMediaBloc popupMediaBloc;

  int buttonIndex = 0;

  @override
  void initState() {
    super.initState();
    loginService = Provider.of<LoginService>(context, listen: false);
    homePageService = Provider.of<HomePageService>(context, listen: false);
    popupMediaBloc =PopupMediaBloc(homePageService, loginService);
    popupMediaBloc.init(widget.partId, "I");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar("Media"),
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
                          side: const BorderSide(color: AppColors.red)
                        )
                      ),
                      child:  Center(child: Text("Image",style: TextStyle(color: buttonIndex == 0 ? Colors.white : AppColors.red),))),
                ),
             //   SizedBox(width: 5.dw,),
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
                              side: const BorderSide(color: AppColors.red)
                          )
                      ),
                      child:  Center(child: Text("Video",style: TextStyle(color: buttonIndex == 1 ? Colors.white : AppColors.red),))),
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
    print(model.length);
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      itemBuilder: (BuildContext context, int index) {
        return Container(
          //height: ScreenSizeConfig.getFullHeight,
          padding: EdgeInsets.all(20.dw),
            child: Expanded(child: Image.network(model[index].image_path,fit: BoxFit.fill,)),
        );
      },);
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
 //   print(model.length);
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
                        backgroundColor: AppColors.red.shade600,
                        fixedSize: Size(40.dw, 40.dh)),
                    onPressed: ()  {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) =>   VideoPlayPage(model[index].image_path)),
                      );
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
