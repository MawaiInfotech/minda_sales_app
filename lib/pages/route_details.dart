import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/route_details_bloc.dart';
import 'package:minda_sales/pages/edit_route_page.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import '../model/route_details_model.dart';
import '../services/login_service.dart';
import '../state/route_details_state.dart';
import '../themes/app_colors.dart';

class RouteDetailsPage extends StatefulWidget {
  const RouteDetailsPage({super.key});

  @override
  State<RouteDetailsPage> createState() => _RouteDetailsPageState();
}

class _RouteDetailsPageState extends State<RouteDetailsPage> {

  late ProfileService profileService;

  late LoginService loginService;

  late RouteDetailsBloc routeDetailsBloc;

  var userId;

  @override
  void initState() {
    super.initState();
    profileService = Provider.of<ProfileService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    userId =  loginService.getCurrentUser?.userId;
    routeDetailsBloc = RouteDetailsBloc(profileService, loginService);
    routeDetailsBloc.init(userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar("My Report Details"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<RouteDetailsBloc, RouteDetailsState>(
      bloc: routeDetailsBloc,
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

  Widget _buildLoading(List<RouteDetailsModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<RouteDetailsModel> model){
    return ListView.builder(
      physics: const ScrollPhysics(),
      shrinkWrap: true,
      itemCount: model.length,

      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.all(10.dw),
          child:  Card(
            child: Row(
              children: [
                _buildColorContainer(),
                _buildContainer(model, index),
              ],
            ),
          ),
        );
      },
    );
  }

  _buildColorContainer(){
    return Container(
        width: 3.dw,
        height: 80.dw,
        color:AppColors.blue
    );
  }

  _buildContainer(List<RouteDetailsModel> model, int index){
    return Expanded(
      child: Padding(
        padding:  EdgeInsets.all(8.0.dw),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.calendar_month,color: AppColors.red,),
                      SizedBox(width: 5.dw,),
                      _buildText("${model[index].fromDate} to ${model[index].toDate}")
                    ],
                  ),
                  SizedBox(height: 10.dh,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.route,color: AppColors.red,),
                      SizedBox(width: 5.dw,),

                      _buildText(model[index].route)
                    ],
                  ),

                ],
              ),
            ),
            model[index].editStatus == "N" ? TextButton(onPressed: () async {
             final shouldInit = await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => EditRoutePage(model[index].id.toString(),model[index].fromDate,model[index].toDate,model[index].route))) as bool;
             if(shouldInit != null && shouldInit) routeDetailsBloc.init(userId);
             }, child: Row(
              children: [
                Icon(Icons.edit,size: 20.dw,),
                const Text(" Edit"),
              ],
            ))
                : Image.asset("assets/images/Approved.png",scale: 20.dw,)
          ],
        ),
      ),
    );
  }

  _buildText(String text){
    return Expanded(
      child: Text(text,style: TextStyle(fontSize: 15.dw,fontWeight: FontWeight.w500),
        maxLines: 4,
        overflow: TextOverflow.ellipsis,),
    );
  }

}
