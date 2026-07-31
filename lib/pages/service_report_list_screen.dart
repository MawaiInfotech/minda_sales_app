import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/service_report_list_bloc.dart';
import 'package:minda_sales/model/service_report_list_model.dart';
import 'package:minda_sales/pages/service_report_screen.dart';
import 'package:minda_sales/pages/service_report_view_screen.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/service_report_list_state.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../bloc/cart_employee_list_bloc.dart';
import '../model/cart_employee_list_model.dart';
import '../prefbox.dart';
import '../services/product_service.dart';
import '../state/cart_employee_list_state.dart';
import '../utils/screen_size_config.dart';

class ServiceReportListScreen extends StatefulWidget {
  const ServiceReportListScreen({super.key});

  @override
  State<ServiceReportListScreen> createState() =>
      _ServiceReportListScreenState();
}

class _ServiceReportListScreenState extends State<ServiceReportListScreen> {

  String selectedFilter = "ALL";

  ValueNotifier<String> user = ValueNotifier("Select Employee");
  ValueNotifier<String> custCode = ValueNotifier("");

  final TextEditingController searchController = TextEditingController();

  List<ServiceReportListModel> allReports = [];
  List<ServiceReportListModel> filteredReports = [];

  DateTime? fromDate;
  DateTime? toDate;
 
  Color getStatusColor(String status) {
    switch (status) {
      case "ACCEPTED":
        return Colors.green;

      case "PENDING":
        return Colors.orange;


      case "REJECTED":
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  void _applyFilter(String filter) {
    setState(() {
      selectedFilter = filter;
      _filterData();
    });
  }

  final DateFormat apiDateFormat = DateFormat("yyyy-MM-dd");
// or use dd/MM/yyyy if your API expects that.


  late ProductService productService;
  late CartEmployeeListBloc cartEmployeeListBloc;
  late ServiceReportService serviceReportService;
  late ServiceReportListBloc serviceReportListBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    productService = Provider.of<ProductService>(context, listen: false);
    serviceReportService =
        Provider.of<ServiceReportService>(context, listen: false);
    serviceReportListBloc = ServiceReportListBloc(serviceReportService);
    serviceReportListBloc.init("", "", "");
    cartEmployeeListBloc = CartEmployeeListBloc(productService);
    cartEmployeeListBloc.reportList(token, userCode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppTopBar("Service Report List",),
      floatingActionButton: userType == "E" ?FloatingActionButton.extended(
        heroTag: "addReport",
        backgroundColor: AppColors.red,
        foregroundColor: Colors.white,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        icon: const Icon(Icons.add_circle_outline),
        label: const Text(
          "Add Report",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ServiceReportScreen(),
            ),
          );
        },
      ) : SizedBox(),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<ServiceReportListBloc, ServiceReportListState>(
      bloc: serviceReportListBloc,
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

  Widget _buildLoading(List<ServiceReportListModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<ServiceReportListModel> model) {
    allReports = List.from(model);
    _filterData(); // ✅ No setState here
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [

          SizedBox(
            height: 36,
            child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                _filterButton("ALL", Colors.indigo, Icons.apps),

                _filterButton("ACCEPTED", Colors.green, Icons.check_circle),

                _filterButton("PENDING", Colors.orange, Icons.schedule),

                _filterButton("REJECTED", Colors.red, Icons.cancel),
              ],
            ),
          ),

          const SizedBox(height: 15),

          /// Search
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      _filterData();
                    });
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Search by Customer or Token",
                    prefixIcon: const Icon(Icons.search, color: Colors.red),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              InkWell(
                onTap: _showFilterDialog,
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.filter_alt,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Total Reports : ${filteredReports.length}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: ListView.builder(
              itemCount: filteredReports.length,
              itemBuilder: (context, index) {
                final report = filteredReports[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [

                      /// Verification Badge
                      // Positioned(
                      //   top: 12,
                      //   right: 12,
                      //   child: Container(
                      //     padding: const EdgeInsets.symmetric(
                      //       horizontal: 10,
                      //       vertical: 5,
                      //     ),
                      //     decoration: BoxDecoration(
                      //       color: report.happyCodeVery == "Y"
                      //           ? Colors.green.shade100
                      //           : Colors.red.shade100,
                      //       borderRadius: BorderRadius.circular(20),
                      //     ),
                      //     child: Row(
                      //       mainAxisSize: MainAxisSize.min,
                      //       children: [
                      //         Icon(
                      //           report.happyCodeVery == "Y"
                      //               ? Icons.verified
                      //               : Icons.cancel_outlined,
                      //           size: 16,
                      //           color: report.happyCodeVery == "Y"
                      //               ? Colors.green
                      //               : Colors.red,
                      //         ),
                      //         const SizedBox(width: 4),
                      //         Text(
                      //           report.happyCodeVery == "Y"
                      //               ? "OTP Verified"
                      //               : "OTP Not Verified",
                      //           style: TextStyle(
                      //             fontSize: 12,
                      //             fontWeight: FontWeight.bold,
                      //             color: report.happyCodeVery == "Y"
                      //                 ? Colors.green
                      //                 : Colors.red,
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),

                      /// Card Content
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          children: [

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.person,
                                  color: Colors.blue,
                                ),
                                const SizedBox(width: 8),

                                Expanded(
                                  child: Text(
                                    report.custName ?? "",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 8),

                                Flexible(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: report.happyCodeVery == "Y"
                                          ? Colors.green.shade100
                                          : Colors.red.shade100,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          report.happyCodeVery == "Y"
                                              ? Icons.verified
                                              : Icons.cancel_outlined,
                                          size: 15,
                                          color: report.happyCodeVery == "Y"
                                              ? Colors.green
                                              : Colors.red,
                                        ),
                                        const SizedBox(width: 4),
                                        Flexible(
                                          child: Text(
                                            report.happyCodeVery == "Y"
                                                ? "OTP Verified"
                                                : "OTP Pending",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: report.happyCodeVery == "Y"
                                                  ? Colors.green
                                                  : Colors.red,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const Divider(height: 20),

                            _buildRow("Token", report.serTokenNo),

                            _buildRow("Date", report.entryDt),

                            _buildRow(
                              "Admin Status",
                              "",
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 5,
                                  ),

                                  decoration: BoxDecoration(
                                    color: getStatusColor(report.status)
                                        .withOpacity(.15),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    report.status,
                                    style: TextStyle(
                                      color: getStatusColor(report.status),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: AppColors.red,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  minimumSize: const Size(double.infinity, 50),
                                ),
                                icon: const Icon(Icons.visibility_outlined),
                                label: const Text(
                                  "View Details",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ServiceReportViewScreen(id: report.id ?? ""),
                                    ),
                                  ).whenComplete(() {
                                    serviceReportListBloc.init("", "", "");
                                  });

                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Future<void> _showFilterDialog() async {
    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text("Filter Reports"),

              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    /// From Date
                    TextFormField(
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "From Date",
                        suffixIcon: const Icon(Icons.calendar_today),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      controller: TextEditingController(
                        text: fromDate == null
                            ? ""
                            : "${fromDate!.day}/${fromDate!.month}/${fromDate!.year}",
                      ),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: fromDate ?? DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime.now(),
                        );

                        if (picked != null) {
                          setDialogState(() {
                            fromDate = picked;
                          });
                        }
                      },
                    ),

                    const SizedBox(height: 15),

                    /// To Date
                    TextFormField(
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "To Date",
                        suffixIcon: const Icon(Icons.calendar_today),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      controller: TextEditingController(
                        text: toDate == null
                            ? ""
                            : "${toDate!.day}/${toDate!.month}/${toDate!.year}",
                      ),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: toDate ?? DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime.now(),
                        );

                        if (picked != null) {
                          setDialogState(() {
                            toDate = picked;
                          });
                        }
                      },
                    ),

                    const SizedBox(height: 15),
                    userType != "E" ? SizedBox() : _buildEmployeeBody(),


                    const SizedBox(height: 20),


                  ],
                ),
              ),

              actions: [

                TextButton(
                  onPressed: () {
                    setState(() {
                      fromDate = null;
                      toDate = null;
                      user.value = "Select Employee";
                      custCode.value = "";
                    });

                    Navigator.pop(context);

                    serviceReportListBloc.init("", "", "");
                  },
                  child: const Text("Clear"),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {

                    final String from =
                    fromDate == null ? "" : apiDateFormat.format(fromDate!);

                    final String to =
                    toDate == null ? "" : apiDateFormat.format(toDate!);

                    Navigator.pop(context);

                    serviceReportListBloc.init(
                      from,
                      to,
                      custCode.value,
                    );
                  },
                  child: const Text("Apply"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildRow(
      String title,
      String value, {
        Widget? child,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          const Text(":   "),
          Expanded(
            child: child ??
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
          ),
        ],
      ),
    );
  }

  Widget _filterButton(String title, Color color, IconData icon) {
    final bool selected = selectedFilter == title;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: () => _applyFilter(title),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: selected
                ? LinearGradient(
              colors: [
                color,
                color.withOpacity(0.75),
              ],
            )
                : null,
            color: selected ? null : Colors.white,
            border: Border.all(
              color: color.withOpacity(.5),
              width: 1.2,
            ),
            boxShadow: [
              if (selected)
                BoxShadow(
                  color: color.withOpacity(.35),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: selected ? Colors.white : color,
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _filterData() {
    if (selectedFilter == "ALL") {
      filteredReports = List.from(allReports);
    } else {
      filteredReports = allReports.where((e) {
        return (e.status).toUpperCase() == selectedFilter.toUpperCase();
      }).toList();
    }

    // Search
    if (searchController.text.isNotEmpty) {
      final search = searchController.text.toLowerCase();

      filteredReports = filteredReports.where((e) {
        return (e.custName ?? "").toLowerCase().contains(search) ||
            (e.serTokenNo ?? "").toLowerCase().contains(search);
      }).toList();
    }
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
                                   // dailyActivityBloc.init(token, custCode.value,dateFormatter.format(selectedDate));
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
