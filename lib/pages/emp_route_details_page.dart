import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/approve_route_bloc.dart';
import 'package:minda_sales/bloc/route_details_bloc.dart';
import 'package:minda_sales/model/report_employee_list_model.dart';
import 'package:minda_sales/model/route_details_model.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/report_employee_list_state.dart';
import 'package:minda_sales/state/route_details_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import '../bloc/report_employee_list_bloc.dart';
import '../services/locartion_service.dart';
import '../services/login_service.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class EmpRouteDetailsPage extends StatefulWidget {
  const EmpRouteDetailsPage({super.key});

  @override
  State<EmpRouteDetailsPage> createState() => _EmpRouteDetailsPageState();
}

class _EmpRouteDetailsPageState extends State<EmpRouteDetailsPage> {

  ValueNotifier<String> user = ValueNotifier("Select Customer");
  ValueNotifier<String> custCode = ValueNotifier("");

  late LocationService locationService;

  late ProfileService profileService;

  late LoginService loginService;

  late ReportEmployeeListBloc reportEmployeeListBloc;

  late RouteDetailsBloc routeDetailsBloc;
  late ApproveRouteBloc approveRouteBloc;

  @override
  void initState() {
    super.initState();
    locationService = Provider.of<LocationService>(context, listen: false);
    profileService = Provider.of<ProfileService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    routeDetailsBloc = RouteDetailsBloc(profileService, loginService);
    routeDetailsBloc.init("");
    reportEmployeeListBloc = ReportEmployeeListBloc(locationService, loginService);
    reportEmployeeListBloc.init();
    approveRouteBloc = ApproveRouteBloc(profileService, loginService);
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppTopBar("Employee Route Report"),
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
    return SingleChildScrollView(
        child: Column(
          children: [
            _buildEmployeeListBody(),
            _buildRouteList(model)
          ],
        ),
    );
  }

  _buildEmployeeListBody(){
    return BlocConsumer<ReportEmployeeListBloc, ReportEmployeeListState>(
      bloc: reportEmployeeListBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildEmployeeLoading,
            content: _buildEmployeeContent,
            success: _buildEmployeeContent,
            failed: (form, __) => _buildEmployeeContent(form));
      },
    );
  }

  Widget _buildEmployeeLoading(List<ReportEmployeeListModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildEmployeeContent(List<ReportEmployeeListModel> model){
    return InkWell(
      onTap: (){
        _buildUserListDialog(model);
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.5.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [AppColors.blue, AppColors.orangeShade300])),
        child: Container(
          alignment: Alignment.centerLeft,
          // height: 60.dh,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                user.value,
                style: TextStyle(
                    color: (user.value ==
                        "Select Customer")
                        ? AppColors.grey
                        : AppColors.black),
              ),
              const Icon(Icons.arrow_drop_down)
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _buildUserListDialog(List<ReportEmployeeListModel> model) {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            // actionsPadding: EdgeInsets.all(5.dw),
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Center(child: Text("Select Customer",style: TextStyle(fontSize: 18.dw,fontWeight: FontWeight.bold,color: AppColors.blue),)),
            titlePadding: EdgeInsets.only(top: 10.dw,),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
             //   height: 200.dw,
                child:ListView.builder(
                    itemCount: model.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              user.value = model[index].empName;
                              custCode.value = model[index].empCode;
                              Navigator.pop(context);
                              routeDetailsBloc.init(custCode.value);
                            },
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(5.0.dw),
                              child: Text(model[index].empName,style: TextStyle(fontSize: 15.dw),),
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
            ),
          );
        });
  }

  _buildRouteList(List<RouteDetailsModel> model){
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
                       Icon(Icons.calendar_month,color: AppColors.red,size: 22.dw,),
                      SizedBox(width: 5.dw,),
                      _buildText("${model[index].fromDate} to ${model[index].toDate}")
                    ],
                  ),
                  SizedBox(height: 10.dh,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Icon(Icons.route,color: AppColors.red,size: 22.dw,),
                      SizedBox(width: 5.dw,),

                      _buildText(model[index].route)
                    ],
                  ),

                ],
              ),
            ),
           model[index].editStatus == "N" ? ElevatedButton(
               onPressed: (){
             _applyApprove(model,index);
           }, child: const Text("Approve"))
            : Image.asset("assets/images/Approved.png",scale: 20.dw,)
          ],
        ),
      ),
    );
  }

  _applyApprove(List<RouteDetailsModel> model, int index) async {
    await approveRouteBloc.init(model[index].id.toString());
    final state= approveRouteBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          routeDetailsBloc.init(custCode.value);
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

  _buildText(String text){
    return Expanded(
      child: Text(text,style: TextStyle(fontSize: 15.dw,fontWeight: FontWeight.w500),
        maxLines: 4,
        overflow: TextOverflow.ellipsis,),
    );
  }

}
