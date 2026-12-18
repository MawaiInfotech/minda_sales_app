import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/pages/device_detailed_graph_screen.dart';
import 'package:minda_sales/state/device_details_state.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import '../bloc/device_details_bloc.dart';
import '../model/device_details_model.dart';
import '../services/iot_service.dart';

class DeviceDetailedAnalysisScreen extends StatefulWidget {
  const DeviceDetailedAnalysisScreen({
    super.key,
    required this.machineId,
  });

  final String machineId;

  @override
  State<DeviceDetailedAnalysisScreen> createState() =>
      _DeviceDetailedAnalysisScreenState();
}

class _DeviceDetailedAnalysisScreenState
    extends State<DeviceDetailedAnalysisScreen> {

  late IotService iotService;
  late DeviceDetailsBloc deviceDetailsBloc;

  @override
  void initState() {
    super.initState();
    iotService = Provider.of<IotService>(context, listen: false);
    deviceDetailsBloc = DeviceDetailsBloc(iotService);
    deviceDetailsBloc.init(widget.machineId);
  }

  String _formatNumber(int number) {
    return NumberFormat('#,##0').format(number);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Detailed Analysis",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<DeviceDetailsBloc, DeviceDetailsState>(
      bloc: deviceDetailsBloc,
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

  Widget _buildLoading(DeviceDetailsModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(DeviceDetailsModel model) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          _buildDeviceHeader(model),

          const SizedBox(height: 20),

          const Text(
            "Primary Metrics",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 14),

          _metricCard(
            icon: Icons.key,
            iconColor: Colors.deepPurple,
            title: "TOTAL KEY COUNT",
            value: model.keycount.toString(),
            unit: "Keys",
          ),

          const SizedBox(height: 14),

          _metricCard(
            icon: Icons.access_time_filled,
            iconColor: Colors.pink,
            title: "TOTAL MOTOR RUNTIME",
            value: model.runtime.toString(),
            unit: "mins",
          ),

          const SizedBox(height: 14),

          _metricCard(
            icon: Icons.bolt,
            iconColor: Colors.lightBlue,
            title: "ENERGY CONSUMPTION",
            value: model.energy.toString(),
            unit: "kWh",
          ),

          const SizedBox(height: 20),

          const SizedBox(height: 22),

          const Text(
            "Cutting Operations",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.55,
            children: [

              _operationCard(
                title: "TOTAL FLAT CUT",
                value: model.flatcut,
                unit: "cuts",
                iconPath: "assets/images/total-flat.png",
                color: Colors.deepPurple,
              ),

              _operationCard(
                title: "SINGLE FLAT",
                value: model.singleside,
                unit: "cuts",
                iconPath: "assets/images/single-flat.png",
                color: Colors.black87,
              ),

              _operationCard(
                title: "DOUBLE FLAT",
                value: model.doubleside,
                unit: "cuts",
                iconPath: "assets/images/double-flat.png",
                color: Colors.indigo,
              ),

              _operationCard(
                title: "TOTAL BIT CUT",
                value: model.bitcut,
                unit: "cuts",
                iconPath: "assets/images/total-bit.png",
                color: Colors.deepOrange,
              ),
            ],
          ),

          const SizedBox(height: 22),

          const SizedBox(height: 22),

          const Text(
            "Cutter Health Status",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          _healthGaugeCard(
            title: "Flat Cutter Health",
            usedCycles: int.tryParse(model.flatcut) ?? 0,
            totalCycles: int.tryParse(model.flat_cutter_health) ?? 0,
            status: model.flat_cutter_health,
          ),

          const SizedBox(height: 16),

          _healthGaugeCard(
            title: "Bit Cutter Health",
            usedCycles: int.tryParse(model.bitcut) ?? 0,
            totalCycles: int.tryParse(model.bit_cutter_health) ?? 0,
            status: model.bit_cutter_health,
          ),

          const SizedBox(height: 24),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff5B5CE2),
                foregroundColor: Colors.white,
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.analytics_outlined),
              label: const Text(
                "VIEW DETAILED ANALYTICS",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: .5,
                  fontSize: 15,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DeviceDetailedGraphScreen(machineId: model.deviceId),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildDeviceHeader(DeviceDetailsModel model) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.12),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Device ID",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            model.deviceId,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),


        ],
      ),
    );
  }

  Widget _metricCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
    required String unit,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [

          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [
                  iconColor.withOpacity(.75),
                  iconColor,
                ],
              ),
            ),
            child: Icon(
              icon,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: .5,
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 6),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        unit,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _operationCard({
    required String title,
    required String value,
    required String unit,
    required String iconPath,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          SizedBox(
            width: 50,
            height: 50,
            // padding: const EdgeInsets.all(9),
            // decoration: BoxDecoration(
            //   color: color,
            //   borderRadius: BorderRadius.circular(10),
            // ),
            child: Image.asset(
              iconPath,
              width: 24,
              height: 24,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: .4,
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    Flexible(
                      child: Text(
                        value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(width: 4),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        unit,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGauge(double remaining) {
    return SizedBox(
      height: 250,
      child: ClipRect(
        child: Align(
          alignment: Alignment.topCenter,
          heightFactor: 0.75, // Shows only the top part of the gauge
          child: SfRadialGauge(
            enableLoadingAnimation: true,
            animationDuration: 1200,
            axes: [
              RadialAxis(
                minimum: 0,
                maximum: 100,
                startAngle: 180,
                endAngle: 0,
                showTicks: false,
                showLabels: false,
                radiusFactor: 0.95,
                axisLineStyle: const AxisLineStyle(thickness: 0),
                ranges: [
                  GaugeRange(
                    startValue: 0,
                    endValue: 25,
                    color: Colors.red,
                    startWidth: 18,
                    endWidth: 18,
                  ),
                  GaugeRange(
                    startValue: 25,
                    endValue: 50,
                    color: Colors.orange,
                    startWidth: 18,
                    endWidth: 18,
                  ),
                  GaugeRange(
                    startValue: 50,
                    endValue: 75,
                    color: Colors.amber,
                    startWidth: 18,
                    endWidth: 18,
                  ),
                  GaugeRange(
                    startValue: 75,
                    endValue: 100,
                    color: Colors.green,
                    startWidth: 18,
                    endWidth: 18,
                  ),
                ],
                pointers: [
                  NeedlePointer(
                    value: remaining,
                    needleLength: 0.7,
                    enableAnimation: true,
                    knobStyle: const KnobStyle(
                      knobRadius: 0.08,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }



  Widget _healthGaugeCard({
    required String title,
    required int usedCycles,
    required int totalCycles,
    required String status,
  }) {
    final double remaining = totalCycles == 0
        ? 0
        : (((totalCycles - usedCycles) / totalCycles) * 100)
        .clamp(0.0, 100.0);
    return Container(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Row(
            children: [

              const Icon(
                Icons.circle,
                size: 10,
                color: Colors.blue,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(remaining),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _getStatus(remaining),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 50,),


          _buildGauge(remaining),

          Transform.translate(
            offset: const Offset(0, -55), // Move text upward
            child: Column(
              children: [
                Text(
                  "$usedCycles / ${_formatNumber(totalCycles)} Cycles Used",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "${remaining.toStringAsFixed(1)}% Remaining Life",
                  style: TextStyle(
                    color: _getStatusColor(remaining),
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getStatus(double remaining) {
    if (remaining <= 33) {
      return "Poor";
    }

    if (remaining <= 66) {
      return "Good";
    }

    return "Excellent";
  }

  Color _getStatusColor(double remaining) {
    if (remaining <= 33) {
      return Colors.red;
    }

    if (remaining <= 66) {
      return Colors.orange;
    }

    return Colors.green;
  }


}
