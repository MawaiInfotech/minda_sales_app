import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:minda_sales/bloc/day_checkinout_bloc.dart';
import 'package:minda_sales/bloc/day_checkinout_entry_bloc.dart';
import 'package:minda_sales/model/day_checkinout_model.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../routes/app_routes.dart';
import '../state/day_checkinout_state.dart';
import '../state/find_location_state.dart';

class DayTrackerScreen extends StatefulWidget {
  const DayTrackerScreen({super.key});

  @override
  _DayTrackerScreenState createState() => _DayTrackerScreenState();
}

class _DayTrackerScreenState extends State<DayTrackerScreen> {
  DateTime? startTime;
  DateTime? endTime;
  String? startAddress;
  String? endAddress;
  Duration duration = Duration.zero;
  Timer? timer;
  bool isDayStarted = false;

  late LocationService locationService;
  late DayCheckInOutBloc dayCheckInOutBloc;
  late DayCheckinoutEntryBloc dayCheckinoutEntryBloc;

  bool _locationPermissionGranted = false;


  @override
  void initState() {
    super.initState();
    _getCurrentPosition();
    locationService = Provider.of<LocationService>(context, listen: false);
    dayCheckInOutBloc = DayCheckInOutBloc(locationService);
    dayCheckInOutBloc.init();
    dayCheckinoutEntryBloc = DayCheckinoutEntryBloc(locationService);
  //  _checkLocationPermissionAndInit();
    Geolocator.requestPermission();
  }

  Future<void> _checkLocationPermissionAndInit() async {
    try {
      Position position = await _getCurrentPosition();
      setState(() {
        _locationPermissionGranted = true;
      });

    //  dayCheckInOutBloc.init();
    } catch (e) {
      setState(() {
        _locationPermissionGranted = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Location permission is required to use this feature.")),
      );
    }
  }


  Future<Position> _getCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Location services are disabled.");
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permission denied forever.");
    }

    return await Geolocator.getCurrentPosition();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: const AppTopBar("Daily Tracker"),
      // Inside build():
      body: _buildBody(),

    );
  }

  _buildBody() {
    return BlocConsumer<DayCheckInOutBloc, DayCheckInOutState>(
      bloc: dayCheckInOutBloc,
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

  Widget _buildLoading(DayCheckInOutModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(DayCheckInOutModel model) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildStylishCard(
              icon: Icons.play_circle_fill,
              title: "Start Time",
              time: model.startTime.isEmpty ? "--:--" : model.startTime,
              address: model.startAddress,
              gradient: LinearGradient(colors: [Colors.green.shade100, Colors.green.shade300]),
            ),
            const SizedBox(height: 20),
            _buildStylishCard(
              icon: Icons.stop_circle,
              title: "End Time",
              time: model.endTime.isEmpty ? "--:--" : model.endTime,
              address: model.endAddress,
              gradient: LinearGradient(colors: [Colors.red.shade100, Colors.red.shade300]),
            ),
            const Spacer(),
      
            if (model.type == "O")
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.checkInCheckoutPage);
                    },
                    icon: const Icon(Icons.location_on),
                    label: const Text("Visit Site"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade700,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            model.type == "I" ? _buildCheckInButton() : model.type == "O" ?_buildCheckOutButton() : SizedBox(),
            // ElevatedButton.icon(
            //   onPressed: model.type == "O" ? endDay : startDay,
            //   icon: Icon(model.type == "O" ? Icons.flag : Icons.play_arrow),
            //   label: Text(model.type == "O" ? "End Day" : "Start Day"),
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: model.type == "O" ? Colors.red : Colors.green,
            //     minimumSize: const Size(double.infinity, 50),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildStylishCard({
    required IconData icon,
    required String title,
    required String time,
    String? address,
    required Gradient gradient,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(icon, color: Colors.black87),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87, // darker text for better contrast
                      )),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black54, // slightly softer text
                    ),
                  ),
                  if (address != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      address,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54, // same soft tone for address
                      ),
                    ),
                  ]
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildCheckInButton()  {
    // Position position = await _getCurrentPosition();
    // String address = await _getAddressFromPosition(position);
    return BlocConsumer<DayCheckinoutEntryBloc, FindLocationState>(
        bloc: dayCheckinoutEntryBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(message ?? "Something")));
                dayCheckInOutBloc.init();
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                  ),
                );
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return const CircularProgressIndicator();
          }, orElse: () {
            return  ElevatedButton.icon(
              onPressed:(){
                dayCheckinoutEntryBloc.init("I");
              },
              icon: const Icon( Icons.play_arrow),
              label: const Text( "Start Day"),
              style: ElevatedButton.styleFrom(
                backgroundColor:Colors.green,
                minimumSize: const Size(double.infinity, 50),
              ),
            );
          });
        });
  }

  _buildCheckOutButton()  {
    // Position position = await _getCurrentPosition();
    // String address = await _getAddressFromPosition(position);
    return BlocConsumer<DayCheckinoutEntryBloc, FindLocationState>(
        bloc: dayCheckinoutEntryBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(message ?? "Something")));
                dayCheckInOutBloc.init();
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                  ),
                );
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return const CircularProgressIndicator();
          }, orElse: () {
            return  ElevatedButton.icon(
              onPressed:(){
                dayCheckinoutEntryBloc.init("O");
              },
              icon: const Icon( Icons.flag),
              label: const Text( "End Day"),
              style: ElevatedButton.styleFrom(
                backgroundColor:Colors.red,
                minimumSize: const Size(double.infinity, 50),
              ),
            );
          });
        });
  }

}
