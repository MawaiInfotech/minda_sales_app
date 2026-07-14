import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/service_report_list_bloc.dart';
import 'package:minda_sales/model/service_report_list_model.dart';
import 'package:minda_sales/pages/service_report_screen.dart';
import 'package:minda_sales/pages/service_report_view_screen.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/service_report_list_state.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../prefbox.dart';

class ServiceReportListScreen extends StatefulWidget {
  const ServiceReportListScreen({super.key});

  @override
  State<ServiceReportListScreen> createState() =>
      _ServiceReportListScreenState();
}

class _ServiceReportListScreenState extends State<ServiceReportListScreen> {

  String selectedFilter = "ALL";

  final TextEditingController searchController = TextEditingController();

  List<ServiceReportListModel> allReports = [];
  List<ServiceReportListModel> filteredReports = [];
 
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


  late ServiceReportService serviceReportService;
  late ServiceReportListBloc serviceReportListBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    serviceReportService =
        Provider.of<ServiceReportService>(context, listen: false);
    serviceReportListBloc = ServiceReportListBloc(serviceReportService);
    serviceReportListBloc.init();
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
          TextField(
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
                      Positioned(
                        top: 12,
                        right: 12,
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
                                size: 16,
                                color: report.happyCodeVery == "Y"
                                    ? Colors.green
                                    : Colors.red,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                report.happyCodeVery == "Y"
                                    ? "OTP Verified"
                                    : "OTP Not Verified",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: report.happyCodeVery == "Y"
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      /// Card Content
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          children: [

                            const SizedBox(height: 10),

                            Row(
                              children: [
                                const Icon(Icons.person, color: Colors.blue),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    report.custName ?? "",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const Divider(height: 20),

                            _buildRow("Token", report.serTokenNo ?? ""),

                            _buildRow("Date", report.entryDt ?? ""),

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
                                    color: getStatusColor(report.status ?? "")
                                        .withOpacity(.15),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    report.status ?? "",
                                    style: TextStyle(
                                      color: getStatusColor(report.status ?? ""),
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
                                    serviceReportListBloc.init();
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
        return (e.status ?? "").toUpperCase() == selectedFilter.toUpperCase();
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
}

