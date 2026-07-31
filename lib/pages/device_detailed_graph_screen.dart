import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/device_chart_bloc.dart';
import 'package:minda_sales/state/device_chart_state.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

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

  List<DeviceTableData> paginatedData(DeviceChartModel model) {
    final data = filteredData(model);

    final start = currentPage * selectedEntries;

    if (start >= data.length) return [];

    final end = (start + selectedEntries > data.length)
        ? data.length
        : start + selectedEntries;

    return data.sublist(start, end);
  }

  int totalPages(DeviceChartModel model) {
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

  List<DeviceTableData> filteredData(DeviceChartModel model) {
    if (searchController.text.isEmpty) {
      return model.tableData;
    }

    return model.tableData.where((e) {
      return e.productionDate
          .toLowerCase()
          .contains(searchController.text.toLowerCase());
    }).toList();
  }

  int selectedEntries = 10;

  int currentPage = 0;

  bool ascending = true;

  int? sortColumnIndex;

  bool loading = false;




  late TooltipBehavior tooltip;

  late IotService iotService;
  late DeviceChartBloc deviceChartBloc;

  @override
  void initState() {
    super.initState();
    tooltip = TooltipBehavior(enable: true);
    iotService = Provider.of<IotService>(context, listen: false);
    deviceChartBloc = DeviceChartBloc(iotService);
    deviceChartBloc.init(widget.machineId, selectedDuration);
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

              _tableCard(model),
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
                padding:
                const EdgeInsets.symmetric(horizontal: 10),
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

  Widget _tableCard(DeviceChartModel model) {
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
                          DropdownMenuItem(value: 10, child: Text("10")),
                          DropdownMenuItem(value: 25, child: Text("25")),
                          DropdownMenuItem(value: 50, child: Text("50")),
                        ],
                        onChanged: (v) {
                          setState(() {
                            selectedEntries = v!;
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

              SizedBox(
                width: 220,
                child: TextField(
                  controller: searchController,
                  onChanged: (_) => setState(() {}),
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
              rows: paginatedData(model)
                  .asMap()
                  .entries
                  .map((entry) {
                final index = entry.key;
                final item = entry.value;

                return DataRow(
                  cells: [
                    DataCell(Text("${index + 1}")),
                    DataCell(Text(item.productionDate.split(" ").first)),
                    DataCell(Text(item.keycount)),
                    DataCell(Text(item.flatcut)),
                    DataCell(Text(item.bitcut)),
                    DataCell(Text(item.singleside)),
                    DataCell(Text(item.doubleside)),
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

