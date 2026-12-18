import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/device_chart_bloc.dart';
import 'package:minda_sales/bloc/iot_analytics_tabledata_bloc.dart';
import 'package:minda_sales/model/iot_analytics_tabledata_list_model.dart';
import 'package:minda_sales/model/iot_analytics_tabledata_model.dart';
import 'package:minda_sales/state/device_chart_state.dart';
import 'package:minda_sales/state/iot_analytics_tabledata_state.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../model/device_chart_model.dart';
import '../services/iot_service.dart';

class DeviceDetailedGraphScreen extends StatefulWidget {
  const DeviceDetailedGraphScreen({super.key, required this.machineId});

  final String machineId;

  @override
  State<DeviceDetailedGraphScreen> createState() =>
      _DeviceDetailedGraphScreenState();
}

class _DeviceDetailedGraphScreenState extends State<DeviceDetailedGraphScreen> {
  String selectedDuration = "month";

  final List<String> durations = [
    "week",
    "month",
    "year",
  ];

  List<IotAnalyticsTabledataListModel> paginatedData(IotAnalyticsTabledataModel model) {
    final data = filteredData(model);

    final start = currentPage * selectedEntries;

    if (start >= data.length) return [];

    final end = (start + selectedEntries > data.length)
        ? data.length
        : start + selectedEntries;

    return data.sublist(start, end);
  }

  int totalPages(IotAnalyticsTabledataModel model) {
    if (filteredData(model).isEmpty) return 1;

    return (filteredData(model).length / selectedEntries).ceil();
  }

  // void _sort<T>(Comparable<T> Function(DeviceChartModel d) getField,
  //     int columnIndex,
  //     bool asc,) {
  //   currentModel.tableData.sort((a, b) {
  //     final aValue = getField(a);
  //     final bValue = getField(b);
  //
  //     return asc
  //         ? Comparable.compare(aValue, bValue)
  //         : Comparable.compare(bValue, aValue);
  //   });
  //
  //   setState(() {
  //     ascending = asc;
  //     sortColumnIndex = columnIndex;
  //   });
  // }

  // Search Controller
  final TextEditingController searchController = TextEditingController();

  List<IotAnalyticsTabledataListModel> filteredData(IotAnalyticsTabledataModel model) {
    if (searchController.text.isEmpty) {
      return model.table_data;
    }

    return model.table_data.where((e) {
      return e.productionDate
          .toLowerCase()
          .contains(searchController.text.toLowerCase());
    }).toList();
  }

  DateTime? fromDate;
  DateTime? toDate;

  String _formatDate(DateTime date) {
    return "${date.year.toString().padLeft(4, '0')}-"
        "${date.month.toString().padLeft(2, '0')}-"
        "${date.day.toString().padLeft(2, '0')}";
  }

  int selectedEntries = 10;

  int currentPage = 0;

  bool ascending = true;

  int? sortColumnIndex;

  bool loading = false;

  late TooltipBehavior tooltip;

  late IotService iotService;
  late DeviceChartBloc deviceChartBloc;
  late IotAnalyticsTabledataBloc iotAnalyticsTabledataBloc;

  @override
  void initState() {
    super.initState();
    tooltip = TooltipBehavior(enable: true);
    iotService = Provider.of<IotService>(context, listen: false);
    deviceChartBloc = DeviceChartBloc(iotService);
    deviceChartBloc.init(widget.machineId, selectedDuration);
    iotAnalyticsTabledataBloc = IotAnalyticsTabledataBloc(iotService);
   // iotAnalyticsTabledataBloc.init(widget.machineId, "2024-08-12", "2028-08-12");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          "Device Analytics",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: _buildBody(),
    );
  }

  BlocConsumer<DeviceChartBloc, DeviceChartState> _buildBody() {
    return BlocConsumer<DeviceChartBloc, DeviceChartState>(
      bloc: deviceChartBloc,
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

  Widget _buildLoading(DeviceChartModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(DeviceChartModel model) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final desktop = constraints.maxWidth > 900;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              desktop
                  ? Row(
                      children: [
                        Expanded(
                          child: _chartCard(
                            title: "Key Count Line Chart",
                            child: _buildKeyChart(model),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _chartCard(
                            title: "Energy Unit Line Chart",
                            child: _buildEnergyChart(model),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        _chartCard(
                          title: "Key Count Line Chart",
                          child: _buildKeyChart(model),
                        ),
                        const SizedBox(height: 16),
                        _chartCard(
                          title: "Energy Unit Line Chart",
                          child: _buildEnergyChart(model),
                        ),
                      ],
                    ),
              const SizedBox(height: 18),
              // _tableCard(model),
              _buildTableBody(),
            ],
          ),
        );
      },
    );
  }

  Widget _chartCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.12),
            blurRadius: 10,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedDuration,
                    items: durations.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(
                          e,
                          style: const TextStyle(fontSize: 13),
                        ),
                      );
                    }).toList(),
                    onChanged: (v) {
                      if (v == null) return;

                      setState(() {
                        selectedDuration = v;
                      });

                      deviceChartBloc.init(
                        widget.machineId,
                        selectedDuration,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 260,
            child: child,
          ),
        ],
      ),
    );
  }

  BlocConsumer<IotAnalyticsTabledataBloc, IotAnalyticsTabledataState> _buildTableBody() {
    return BlocConsumer<IotAnalyticsTabledataBloc, IotAnalyticsTabledataState>(
      bloc: iotAnalyticsTabledataBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildTableLoading,
            content: _buildTableContent,
            success: _buildTableContent,
            failed: (form, __) => _buildTableContent(form));
      },
    );
  }

  Widget _buildTableLoading(IotAnalyticsTabledataModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildTableContent(IotAnalyticsTabledataModel model) {
    return _tableCard(model);
  }

  Widget _tableCard(IotAnalyticsTabledataModel model) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.12),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Device Data",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            children: [

              // Show Entries
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Show"),
                  const SizedBox(width: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        value: selectedEntries,
                        items: const [
                          DropdownMenuItem(
                            value: 10,
                            child: Text("10"),
                          ),
                          DropdownMenuItem(
                            value: 25,
                            child: Text("25"),
                          ),
                          DropdownMenuItem(
                            value: 50,
                            child: Text("50"),
                          ),
                        ],
                        onChanged: (v) {
                          if (v == null) return;

                          setState(() {
                            selectedEntries = v;
                            currentPage = 0;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(width: 6),
                  const Text("entries"),
                ],
              ),

              // From Date


              // Reload Button
              // ElevatedButton.icon(
              //   onPressed: _reloadTableData,
              //   icon: const Icon(
              //     Icons.refresh,
              //     size: 18,
              //   ),
              //   label: const Text("Reload"),
              //   style: ElevatedButton.styleFrom(
              //     backgroundColor: const Color(0xff0A174B),
              //     foregroundColor: Colors.white,
              //     padding: const EdgeInsets.symmetric(
              //       horizontal: 16,
              //       vertical: 12,
              //     ),
              //     shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(6),
              //     ),
              //   ),
              // ),

              // Download PDF
              ElevatedButton.icon(
                onPressed: () => _downloadPdf(model.pdfUrl),
                icon: const Icon(
                  Icons.picture_as_pdf,
                  size: 18,
                ),
                label: const Text("Download PDF"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),

              _dateFilterButton(
                label: "From Date",
                date: fromDate,
                onTap: _selectFromDate,
              ),

              // To Date
              _dateFilterButton(
                label: "To Date",
                date: toDate,
                onTap: _selectToDate,
              ),

              // Search
              SizedBox(
                width: 220,
                child: TextField(
                  controller: searchController,
                  onChanged: (_) {
                    setState(() {
                      currentPage = 0;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Search by date...",
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor:
                  MaterialStateProperty.all(const Color(0xffF3F5F8)),
              headingTextStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 13,
              ),
              dataRowMinHeight: 42,
              dataRowMaxHeight: 44,
              columnSpacing: 30,
              columns: const [
                DataColumn(label: Text("#")),
                DataColumn(label: Text("Date")),
                DataColumn(label: Text("Key")),
                DataColumn(label: Text("Flat")),
                DataColumn(label: Text("Bit")),
                DataColumn(label: Text("Single")),
                DataColumn(label: Text("Double")),
                DataColumn(label: Text("Unit")),
                DataColumn(label: Text("Runtime")),
              ],
              rows: paginatedData(model).asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;

                return DataRow(
                  cells: [
                    DataCell(Text("${index + 1}")),
                    DataCell(Text(item.productionDate.split(" ").first)),
                    DataCell(Text(item.keyCount)),
                    DataCell(Text(item.flatCut)),
                    DataCell(Text(item.bitCut)),
                    DataCell(Text(item.singleSide)),
                    DataCell(Text(item.doubleSide)),
                    DataCell(Text(item.energy)),
                    DataCell(Text(item.runtime)),
                  ],
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 18),
        ],
      ),
    );
  }

  Future<void> _selectFromDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: fromDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        fromDate = picked;

        if (toDate != null && toDate!.isBefore(picked)) {
          toDate = null;
        }
      });

      // Reload only when both dates are selected
      if (toDate != null) {
        _reloadTableData();
      }
    }
  }

  Future<void> _selectToDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: toDate ?? fromDate ?? DateTime.now(),
      firstDate: fromDate ?? DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        toDate = picked;
      });

      // Reload only when both dates are selected
      if (fromDate != null && toDate != null) {
        _reloadTableData();
      }
    }
  }

  // Future<void> _selectToDate() async {
  //   final picked = await showDatePicker(
  //     context: context,
  //     initialDate: toDate ?? fromDate ?? DateTime.now(),
  //     firstDate: fromDate ?? DateTime(2020),
  //     lastDate: DateTime(2100),
  //   );
  //
  //   if (picked != null) {
  //     setState(() {
  //       toDate = picked;
  //     });
  //   }
  // }

  void _reloadTableData() {
    if (fromDate == null || toDate == null) return;

    if (toDate!.isBefore(fromDate!)) return;

    setState(() {
      currentPage = 0;
    });

    iotAnalyticsTabledataBloc.init(
      widget.machineId,
      _formatDate(fromDate!),
      _formatDate(toDate!),
    );
  }

  Future<void> _downloadPdf(String? pdfUrl) async {
    if (pdfUrl == null || pdfUrl.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("PDF is not available"),
        ),
      );
      return;
    }

    final uri = Uri.tryParse(pdfUrl);

    if (uri == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid PDF URL"),
        ),
      );
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched) {
        throw Exception("Could not open PDF");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to open PDF"),
        ),
      );
    }
  }

  Widget _dateFilterButton({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey.shade300,
          ),
          borderRadius: BorderRadius.circular(6),
          color: Colors.white,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.calendar_today,
              size: 17,
            ),
            const SizedBox(width: 8),
            Text(
              date == null
                  ? label
                  : _formatDate(date),
              style: TextStyle(
                fontSize: 13,
                color: date == null
                    ? Colors.grey.shade600
                    : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyChart(DeviceChartModel model) {
    final data = model.chart.labels.asMap().entries.toList();

    return SfCartesianChart(
      tooltipBehavior: tooltip,
      legend: const Legend(
        isVisible: true,
        position: LegendPosition.top,
        overflowMode: LegendItemOverflowMode.wrap,
      ),
      plotAreaBorderWidth: 0,
      primaryXAxis: CategoryAxis(),
      primaryYAxis: NumericAxis(
        minimum: 0,
        interval: 5,
      ),
      series: <CartesianSeries>[
        LineSeries<MapEntry<int, String>, String>(
          name: "Total Key Cut",
          color: Colors.red,
          width: 2,
          markerSettings: const MarkerSettings(isVisible: true),
          dataSource: data,
          xValueMapper: (e, _) => e.value,
          yValueMapper: (e, _) => model.chart.keyCount[e.key],
        ),
        LineSeries<MapEntry<int, String>, String>(
          name: "Flat Cut",
          color: Colors.blue,
          width: 2,
          markerSettings: const MarkerSettings(isVisible: true),
          dataSource: data,
          xValueMapper: (e, _) => e.value,
          yValueMapper: (e, _) => model.chart.flatCut[e.key],
        ),
        LineSeries<MapEntry<int, String>, String>(
          name: "Single Side",
          color: Colors.green,
          width: 2,
          markerSettings: const MarkerSettings(isVisible: true),
          dataSource: data,
          xValueMapper: (e, _) => e.value,
          yValueMapper: (e, _) => model.chart.singleSide[e.key],
        ),
        LineSeries<MapEntry<int, String>, String>(
          name: "Double Side",
          color: Colors.orange,
          width: 2,
          markerSettings: const MarkerSettings(isVisible: true),
          dataSource: data,
          xValueMapper: (e, _) => e.value,
          yValueMapper: (e, _) => model.chart.doubleSide[e.key],
        ),
        LineSeries<MapEntry<int, String>, String>(
          name: "Bit Cut",
          color: Colors.deepPurple,
          width: 2,
          markerSettings: const MarkerSettings(isVisible: true),
          dataSource: data,
          xValueMapper: (e, _) => e.value,
          yValueMapper: (e, _) => model.chart.bitCut[e.key],
        ),
      ],
    );
  }

  Widget _buildEnergyChart(DeviceChartModel model) {
    final data = model.chart.labels.asMap().entries.toList();

    return SfCartesianChart(
      tooltipBehavior: tooltip,
      legend: const Legend(
        isVisible: true,
        position: LegendPosition.top,
      ),
      plotAreaBorderWidth: 0,
      primaryXAxis: CategoryAxis(
        majorGridLines: const MajorGridLines(width: 0),
        axisLine: const AxisLine(width: 1),
      ),
      primaryYAxis: NumericAxis(
        minimum: 0,
        interval: 50, // Adjust according to your data range
        majorGridLines: MajorGridLines(
          color: Colors.grey.shade300,
        ),
      ),
      series: <CartesianSeries>[
        SplineSeries<MapEntry<int, String>, String>(
          name: "Energy",
          color: Colors.red,
          width: 3,
          markerSettings: const MarkerSettings(
            isVisible: true,
          ),
          dataSource: data,
          animationDuration: 1200,
          xValueMapper: (e, _) => e.value,
          yValueMapper: (e, _) => model.chart.energy[e.key],
        ),
      ],
    );
  }
}
