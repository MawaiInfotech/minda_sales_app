import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/event_bloc.dart';
import 'package:minda_sales/model/event_model.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/event_state.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {

  List date = [
    "Sat, 23 Mar",
    "Mon, 25 Mar",
    "Tue, 9 Apr",
    "Fri, 12 Apr",
    "Wed, 17 Apr",
  ];

  List topic = [
    "Personality Development",
    "Legal Farming",
    "Invoice Information",
    "Reactive Programming",
    "Internet Of Things",
  ];

  List images = [
    "https://fosterdevelopment.org/wp-content/uploads/2023/02/Superacion_Personal_746x419_EN.jpg",
    "https://www.english-pro.in/wp-content/uploads/2021/07/personality-development-course-in-chandigarh-1080x400.jpg",
    "https://distributedsystemsauthority.com/wp-content/uploads/2019/09/reactor_Rx-1024x638.jpg",
    "https://fosterdevelopment.org/wp-content/uploads/2023/02/Superacion_Personal_746x419_EN.jpg",
    "https://fosterdevelopment.org/wp-content/uploads/2023/02/Superacion_Personal_746x419_EN.jpg",
  ];

  late LoginService loginService;
  late HomePageService homePageService;

  late EventBloc eventBloc;

  @override
  void initState() {
    super.initState();
     homePageService = Provider.of<HomePageService>(context, listen: false);
     loginService = Provider.of<LoginService>(context, listen: false);
     eventBloc = EventBloc(homePageService, loginService);
     eventBloc.init("");
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar("Upcoming Events"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<EventBloc, EventState>(
      bloc: eventBloc,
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

  Widget _buildLoading(List<EventModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<EventModel> model){
    return Container(
      color: AppColors.grey.shade100,
      padding: EdgeInsets.all(15.dw),
      child: ListView.builder(
        itemCount: model.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding:  EdgeInsets.symmetric(vertical: 15.dw),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${model[index].day.substring(0,3)}, ${model[index].date}',style: TextStyle(fontSize: 20.dw,fontWeight: FontWeight.w600),),
                SizedBox(height: 10.dh,),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.circular(20.dw),
                  ),
                  child: Card(
                    margin: EdgeInsets.only(left: 3.dw),
                    color: AppColors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.dw)
                    ),
                    child: Padding(
                      padding:  EdgeInsets.only(bottom: 18.dh),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 140.dh,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20.dw),
                                topRight: Radius.circular(16.dw),
                              ),
                              image: DecorationImage(
                                  image: NetworkImage
                                    (model[index].imagePath,),
                                  fit: BoxFit.fill
                              ),
                            ),
                          ),
                          SizedBox(height: 20.dh,),
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 15.dw),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(model[index].title,style: TextStyle(fontSize: 18.dw,fontWeight: FontWeight.w600),),
                                SizedBox(height: 5.dh,),
                                Text("${model[index].time} - ${model[index].endTime}",style: TextStyle(fontSize: 14.dw,color: AppColors.grey.shade700),),
                                TextButton(
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    tapTargetSize: MaterialTapTargetSize.shrinkWrap
                                  ),
                                    onPressed: () {  },
                                child: Text("+ click to join",style: TextStyle(fontSize: 15.dw,color: AppColors.blue,),
                                ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          );
        },),
    );
  }
}
