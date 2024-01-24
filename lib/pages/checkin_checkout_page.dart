import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lottie/lottie.dart';
import 'package:minda_sales/bloc/find_location_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/find_location_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class CheckInCheckOutPage extends StatefulWidget {
  const CheckInCheckOutPage({super.key});

  @override
  State<CheckInCheckOutPage> createState() => _CheckInCheckOutPageState();
}

class _CheckInCheckOutPageState extends State<CheckInCheckOutPage> {

  String? _currentAddress;
  Position? _currentPosition;

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
              'Location services are disabled. Please enable the services')));
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Location permissions are denied')));
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
              'Location permissions are permanently denied, we cannot request permissions.')));
      return false;
    }
    return true;
  }

  Future<void> _getCurrentPosition() async {
    final hasPermission = await _handleLocationPermission();

    if (!hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) {
      setState(() => _currentPosition = position);
      _getAddressFromLatLng(_currentPosition!);
    }).catchError((e) {
      debugPrint(e);
    });
  }

  Future<void> _getAddressFromLatLng(Position position) async {
    await placemarkFromCoordinates(
        _currentPosition!.latitude, _currentPosition!.longitude)
        .then((List<Placemark> placemarks) {
      Placemark place = placemarks[0];
      setState(() {
        _currentAddress =
        '${place.street}, ${place.subLocality}, ${place.subAdministrativeArea}, ${place.postalCode}';
      });
    }).catchError((e) {
      debugPrint(e);
    });
  }

  late HomePageService homePageService;
  late LoginService loginService;

  late FindLocationBloc findLocationBloc;

  var token;
  var userId;

  @override
  void initState() {
    super.initState();
    homePageService = Provider.of<HomePageService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser!.token!;
    userId = loginService.getCurrentUser!.userId!;
    findLocationBloc = FindLocationBloc(homePageService);
    _getCurrentPosition();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      body: _buildBody(),
    );
  }
  _buildBody(){
    return Column(
      children: [
        _buildBoldHeadingText("Mark Location"),
        _buildLottieContainer(),
        _buildButtonRow()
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
    return SizedBox(height: 200.dh,child:
    Lottie.asset("assets/lottie/checkin.json",));
  }

  _buildButtonRow(){
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 8.0.dw,horizontal: 10.dw),
      child: Row(
        children: [
         _buildCheckInColumn(),
          SizedBox(width: 10.dw,),
         _buildCheckOutColumn()
        ],
      ),
    );
  }

  _buildCheckInColumn(){
    return  Expanded(
      child: Column(
        children: [
          _buildCheckInButton(),

          // Card(
          //   child: Column(
          //     children: [
          //       Container(
          //         width: double.infinity,
          //
          //         padding: EdgeInsets.all(6.dw),
          //
          //         decoration: BoxDecoration(
          //             color: AppColors.orange,
          //           borderRadius: BorderRadius.only(
          //             topLeft: Radius.circular(5.dw),
          //             topRight: Radius.circular(5.dw),
          //
          //           )
          //         ),
          //         child: const Center(child: Text("Check In")),
          //       ),
          //       Padding(padding: EdgeInsets.all(10.dw),
          //       child: Column(
          //         children: [
          //           // Text('LAT: ${_currentPosition?.latitude ?? ""}'),
          //           // Text('LNG: ${_currentPosition?.longitude ?? ""}'),
          //           // Text("9:40 AM",style: TextStyle(color: AppColors.blue,fontWeight: FontWeight.bold,fontSize: 15.dw),),
          //           // SizedBox(height: 5.dw,),
          //           // Text('ADDRESS: ${_currentAddress ?? ""}',style: TextStyle(
          //           //   fontSize: 12.dw
          //           // ),),
          //         ],
          //       ),)
          //     ],
          //   ),
          // )
        ],
      ),
    );
  }

  _buildCheckInButton(){
    return BlocConsumer<FindLocationBloc, FindLocationState>(
        bloc: findLocationBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message ?? "Something")));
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
                    onPressed: (){
                      _applyCheckIn("I");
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
            return  ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange
                ),
                onPressed: (){
                 // _applyCheckIn("O");
                },
                child: const Center(child: Text("Check Out"))
            );
          }, orElse: () {
            return Center(
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange
                  ),
                  onPressed: (){
                    _applyCheckIn("O");
                  },
                  child: const Center(child: Text("Check Out"))
              ),
            );
          });
        });

  }

  _applyCheckIn(String type) async{
    print(_currentPosition?.latitude);
    final data = {
      "token" : token,
      "user_id" : userId,
      "latitude" : _currentPosition?.latitude ,
      "longitude" : _currentPosition?.longitude,
      "type" : type
    };
    await findLocationBloc.init(data);
  }

  _buildCheckOutColumn(){
    return  Expanded(
      child: Column(
        children: [
          _buildCheckOutButton(),

          // Card(
          //   child: Column(
          //     children: [
          //       Container(
          //         width: double.infinity,
          //
          //         padding: EdgeInsets.all(6.dw),
          //
          //         decoration: BoxDecoration(
          //             color: AppColors.orange,
          //             borderRadius: BorderRadius.only(
          //               topLeft: Radius.circular(5.dw),
          //               topRight: Radius.circular(5.dw),
          //
          //             )
          //         ),
          //         child: const Center(child: Text("Check Out")),
          //       ),
          //       Padding(padding: EdgeInsets.all(10.dw),
          //         child: Column(
          //           children: [
          //             // Text('LAT: ${_currentPosition?.latitude ?? ""}'),
          //             // Text('LNG: ${_currentPosition?.longitude ?? ""}'),
          //             Text("6:10 AM",style: TextStyle(color: AppColors.blue,fontWeight: FontWeight.bold,fontSize: 15.dw),),
          //             SizedBox(height: 5.dw,),
          //             Text('ADDRESS: ${_currentAddress ?? ""}',style: TextStyle(
          //                 fontSize: 12.dw
          //             ),),
          //           ],
          //         ),)
          //     ],
          //   ),
          // )
        ],
      ),
    );
  }

}
