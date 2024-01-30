import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:minda_sales/bloc/checkinout_bloc.dart';
import 'package:minda_sales/bloc/find_location_bloc.dart';
import 'package:minda_sales/model/checkinout_model.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/checkinout_state.dart';
import 'package:minda_sales/state/find_location_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import '../model/checkinout_list_model.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';
import 'camera_screen.dart';

class CheckInCheckOutPage extends StatefulWidget {
  const CheckInCheckOutPage({super.key});

  @override
  State<CheckInCheckOutPage> createState() => _CheckInCheckOutPageState();
}

class _CheckInCheckOutPageState extends State<CheckInCheckOutPage> {




  late LocationService locationService;

  late LoginService loginService;

  late FindLocationBloc findLocationBloc;

  late CheckInOutBloc checkInOutBloc;

  var token;
  var userId;

  bool type = true;


  @override
  void initState() {
    super.initState();
    locationService = Provider.of<LocationService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser!.token!;
    userId = loginService.getCurrentUser!.userId!;
    findLocationBloc = FindLocationBloc(locationService,loginService);
    checkInOutBloc = CheckInOutBloc(locationService);
    checkInOutBloc.init(token, userId);
    Geolocator.requestPermission();

  }

  // void loc()async{
  //   final location = await Geolocator.getCurrentPosition();
  // }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.all(8.0.dw),
          child: ElevatedButton(
            onPressed: (){
              Navigator.pushNamed(context, AppRoutes.locationDetailPage);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.darkOrange),
            child:  Text("Location Details", style: TextStyle(fontSize: 20.dw, fontWeight: FontWeight.bold),),
          ),
        ),
      ),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<CheckInOutBloc, CheckInOutState>(
      bloc: checkInOutBloc,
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

  Widget _buildLoading(CheckInOutModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(CheckInOutModel model){
    return Column(
      children: [
        _buildBoldHeadingText("Mark Location"),
        _buildLottieContainer(),
        _buildButtonRow(model),
        _buildAttendanceList(model.data)
      ],
    );
  }

  _buildBoldHeadingText(String title) {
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

  _buildLottieContainer(){
    return SizedBox(height: 180.dh,child:
    Lottie.asset("assets/lottie/attendance.json",));
  }

  _buildButtonRow(CheckInOutModel model){
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 8.0.dw,horizontal: 10.dw),
      child: model.type == "I" ?  _buildCheckOutButton() : _buildCheckInButton()
    );
  }

  _buildCheckInButton(){
    return BlocConsumer<FindLocationBloc, FindLocationState>(
        bloc: findLocationBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message ?? "Something")));
                checkInOutBloc.init(token, userId);
              //  Navigator.pop(context, true);
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return const CircularProgressIndicator();
          }, orElse: () {
            return Center(
              child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue
                    ),
                    onPressed: () async {
                      XFile? imagePicture = await launchCustomImagePicker(context);
                      _applyCheckIn("I",imagePicture!.path);
                    },
                    child: const Center(child: Text("Check In"))
                ),
            );
          });
        });

  }

  _buildCheckOutButton(){
    return BlocConsumer<FindLocationBloc, FindLocationState>(
        bloc: findLocationBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message ?? "Something")));
                checkInOutBloc.init(token, userId);
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return  const Center(child: CircularProgressIndicator());
          }, orElse: () {
            return Center(
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange
                  ),
                  onPressed: () async{
                    XFile? imagePicture = await launchCustomImagePicker(context);
                    _applyCheckIn("O",imagePicture!.path);
                  },
                  child: const Center(child: Text("Check Out"))
              ),
            );
          });
        });

  }

  _applyCheckIn(String type,file) async{

    await findLocationBloc.init(type,file);
  }

  _buildAttendanceList(List<CheckInOutListModel> model){
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: model.length,

        itemBuilder: (BuildContext context, int index) {
          return Padding(
              padding: EdgeInsets.all(10.dw),
            child:  Card(
              child: Row(
                children: [
                  Container(
                    width: 3.dw,
                    height: 100.dw,
                    color: model[index].punchType == "I" ? AppColors.blue : AppColors.darkOrange
                  ),
                  Padding(
                    padding:  EdgeInsets.all(8.0.dw),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            _buildHeadingText("Time          :   "),
                            _buildText(model[index].officePunch)
                          ],
                        ),
                        Row(
                          children: [
                            _buildHeadingText("Type          :   "),
                            _buildText(model[index].punchTypeMain)
                          ],
                        ),
                        Row(
                          children: [
                            _buildHeadingText("Address    :   "),
                            _buildText(model[index].address)
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  _buildHeadingText(String text){
    return Padding(
      padding: EdgeInsets.all(4.0.dw),
      child: Text(text,style: TextStyle(fontSize: 14.dw, fontWeight: FontWeight.bold),),
    );
  }

  _buildText(String text){
    return SizedBox(
      width: ScreenSizeConfig.dWidth/2.2.dw,
        child: Text(text,style: TextStyle(fontSize: 12.dw),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,));
  }


  static Future<XFile?> launchCustomImagePicker(BuildContext context, {CameraDevice camera = CameraDevice.front}) async {
    PermissionStatus permission = await Permission.camera.status;
    if (permission.isGranted) {
      File? selectedFile = await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => CameraScreen(camera: camera),
        ),
      );
      if (selectedFile != null) {
        return XFile(selectedFile.path);
      } else {
        return null;
      }
    }

    if (permission.isDenied) {
      permission = await Permission.camera.request();
      if (permission.isGranted) {
        File? selectedFile = await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CameraScreen(camera: camera),
          ),
        );

        if (selectedFile != null) {
          return XFile(selectedFile.path);
        } else {
          // HelperUI.showSnackBar(strTile: STRING_ERROR, strMessage: 'No image selected');
          return null;
        }
      }
      if (permission.isDenied ||
          permission.isPermanentlyDenied ||
          permission.isRestricted) {
        // HelperUI.showCameraPermissionBottomSheet();
      }
    }
    return null;
  }

}
