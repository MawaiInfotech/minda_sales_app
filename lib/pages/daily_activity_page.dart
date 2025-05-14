import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/daily_activity_bloc.dart';
import 'package:minda_sales/model/daily_activity_model.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/state/daily_activity_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../bloc/cart_employee_list_bloc.dart';
import '../model/cart_employee_list_model.dart';
import '../prefbox.dart';
import '../services/product_service.dart';
import '../state/cart_employee_list_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class DailyActivityPage extends StatefulWidget {
  @override
  _DailyActivityPageState createState() => _DailyActivityPageState();
}

class _DailyActivityPageState extends State<DailyActivityPage> {
  String? selectedEmployee;
  DateTime selectedDate = DateTime.now();

  final List<String> employees = ['Anurag', 'Jatin', 'Pranav'];
  final List<Map<String, dynamic>> visits = [
    {
      'customerName': 'ABC Store',
      'checkIn': '09:00 AM',
      'checkOut': '09:45 AM',
      'location': 'Downtown, NY',
      'duration': '45 mins',
      'travelTime': '10 mins',
    },
    {
      'customerName': 'XYZ Mart',
      'checkIn': '10:15 AM',
      'checkOut': '11:00 AM',
      'location': 'Uptown, NY',
      'duration': '45 mins',
      'travelTime': '15 mins',
    },
  ];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2022),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });

      if (custCode.value.isNotEmpty){
        dailyActivityBloc.init(token, custCode.value, dateFormatter.format(selectedDate));
        print("API triggered for: ${dateFormatter.format(selectedDate)}");
      }
    }

  }

  late LocationService locationService;
  late ProductService productService;

  late DailyActivityBloc dailyActivityBloc;

  late CartEmployeeListBloc cartEmployeeListBloc;


  ValueNotifier<String> user = ValueNotifier("Select Employee");
  ValueNotifier<String> custCode = ValueNotifier("");

  final dateFormatter = DateFormat('yyyy-MM-dd');

  @override
  void initState() {
    super.initState();
    locationService = Provider.of<LocationService>(context, listen: false);
    productService = Provider.of<ProductService>(context, listen: false);
    dailyActivityBloc = DailyActivityBloc(locationService);
  //  userType == "E" ? null: cartBloc.init(token, userCode,userCode);
    cartEmployeeListBloc = CartEmployeeListBloc(productService);
    cartEmployeeListBloc.reportList(token, userCode);
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: const AppTopBar("Daily Activity Report"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<DailyActivityBloc, DailyActivityState>(
      bloc: dailyActivityBloc,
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

  Widget _buildLoading(DailyActivityModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(DailyActivityModel model) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Column(
        children: [
          // Employee & Date Row
          Row(
            children: [
              Expanded(child: _buildEmployeeBody()),
              const SizedBox(width: 12),
              ElevatedButton.icon(
                onPressed: () => _selectDate(context),
                icon: const Icon(Icons.calendar_month_rounded),
                label: Text(DateFormat('dd MMM yyyy').format(selectedDate)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Summary Header Card
          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            clipBehavior: Clip.antiAlias, // Important for clipping image to card shape
            child: Stack(
              children: [
                // Background image
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/bg.jpeg',
                    fit: BoxFit.cover,
                  ),
                ),

                // Semi-transparent overlay (optional, to improve readability)
                Positioned.fill(
                  child: Container(
                    color: Colors.white.withOpacity(0.75),
                  ),
                ),

                // Foreground content
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildHeaderItem(Icons.location_on_rounded, "Total Visits", model.totalVisits),
                          _buildHeaderItem(Icons.directions_car_filled_rounded, " Total Travel Time", model.totalTravelTime),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildHeaderItem(Icons.work_history, "Total Working Hours", model.totalWorkingHours),
                          _buildHeaderItem(Icons.timer, "Actual Visit Time", model.totalVisitTime),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Visits List
          Expanded(
            child: ListView.builder(
              itemCount: model.Visit_Details.length,
              itemBuilder: (context, index) {
                final visit = model.Visit_Details[index];
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          model.Visit_Details[index].empCode,
                          style:  TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.red,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildVisitRow("Check-In", model.Visit_Details[index].checkIn),
                        _buildVisitRow("Check-Out", model.Visit_Details[index].checkOut),
                        _buildVisitRow("Check-In Add.", model.Visit_Details[index].address),
                        _buildVisitRow("Check-Out Add.", model.Visit_Details[index].address1),
                        _buildVisitRow("Duration", model.Visit_Details[index].durationMins),
                        _buildVisitRow("Travel Time", model.Visit_Details[index].lastVisit),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }



  _buildEmployeeBody(){
    return BlocConsumer<CartEmployeeListBloc, CartEmployeeListState>(
      bloc: cartEmployeeListBloc,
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

  Widget _buildEmployeeLoading(List<CartEmployeeListModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget _buildEmployeeContent(List<CartEmployeeListModel> model){
    return InkWell(
      onTap: (){
        _buildUserListDialog(model);
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            color: AppColors.blue
        ),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: user,
            builder: (context, value, child) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(user.value,overflow: TextOverflow.ellipsis,
                    style: TextStyle(overflow: TextOverflow.ellipsis,
                      color: (user.value == "Select Employee")
                          ? AppColors.grey.shade700
                          : AppColors.black,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_drop_down)
              ],
            ),
          ),
        ),
      ),
    );
  }


  Future<void> _buildUserListDialog(List<CartEmployeeListModel> model) {
    final listNotifier = SearchableEmployeeListNotifier(model);
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(10),),
            ),
            titlePadding: EdgeInsets.symmetric(horizontal: 20.dw,vertical: 5.dh),
            contentPadding: EdgeInsets.symmetric(horizontal: 20.dw,vertical: 5.dh),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Select or search Customer",
                    style:
                    TextStyle(fontSize: 18.dw, fontWeight: FontWeight.w500,color: AppColors.blue),
                  ),
                ),
                SizedBox(height: 10.dh,),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration:  InputDecoration(
                    contentPadding: EdgeInsets.all(5.dw),
                    hintText: "search here...",
                    hintStyle: TextStyle(fontSize: 14.dw),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.black,
                      size: 22.dw,
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.grey.shade300,
                        ),
                        borderRadius: BorderRadius.circular(30.dw)
                    ),
                    focusedBorder:  OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300),
                        borderRadius: BorderRadius.circular(30.dw)

                    ),
                  ),
                )
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                // height: 200.dw,
                child:ValueListenableBuilder<List<CartEmployeeListModel>>(
                    valueListenable: listNotifier,
                    builder: (context, list, widget){
                      return ListView.builder(
                          itemCount: list.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    user.value = list[index].empName;
                                    custCode.value = list[index].empCode;
                                    Navigator.pop(context);
                                   dailyActivityBloc.init(token, custCode.value,dateFormatter.format(selectedDate));
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(list[index].empName,style: TextStyle(fontSize: 15.dw),),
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
                          });
                    }
                )
            ),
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

  Widget _buildHeaderItem(IconData icon, String title, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: AppColors.black,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 13,
          ),
        ),
      ],
    );
  }



  Widget _buildVisitRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 1, child: Text(label,style: const TextStyle(color: Colors.blueGrey,fontWeight: FontWeight.w500),)),
          const SizedBox(width: 10,),
          const Text(":"),
          const SizedBox(width: 10,),
          Expanded(flex: 2,child: Text(value,style: const TextStyle(fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }
}

class SearchableEmployeeListNotifier extends ValueNotifier<List<CartEmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
    //  print("INITIAL VALUE WAS $value");
  }

  late List<CartEmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.empName.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}