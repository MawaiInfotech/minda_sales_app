import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/device_info_bloc.dart';
import 'package:minda_sales/bloc/machine_switch_bloc.dart';
import 'package:minda_sales/model/device_info_model.dart';
import 'package:minda_sales/pages/device_detailed_analysis_screen.dart';
import 'package:provider/provider.dart';

import '../services/iot_service.dart';
import '../state/device_info_state.dart';
import '../state/machine_switch_state.dart';

class DeviceInformationScreen extends StatefulWidget {
  const DeviceInformationScreen({super.key, required this.machineId});

  final String machineId;

  @override
  State<DeviceInformationScreen> createState() =>
      _DeviceInformationScreenState();
}

class _DeviceInformationScreenState extends State<DeviceInformationScreen> {

  bool? immobilizer;

  late IotService iotService;
  late DeviceInfoBloc deviceInfoBloc;
  late MachineSwitchBloc machineSwitchBloc;

  @override
  void initState() {
    super.initState();
    iotService = Provider.of<IotService>(context, listen: false);
    deviceInfoBloc = DeviceInfoBloc(iotService);
    deviceInfoBloc.init(widget.machineId);
    machineSwitchBloc = MachineSwitchBloc(iotService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text(
          "Device Information",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<DeviceInfoBloc, DeviceInfoState>(
      bloc: deviceInfoBloc,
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

  Widget _buildLoading(DeviceInfoModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(DeviceInfoModel model) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [

          _deviceIdentityCard(model),

          const SizedBox(height: 15),

          _motorHealthCard(model),

          const SizedBox(height: 15),

          _deviceControlCard(model),

          const SizedBox(height: 15),

          const SizedBox(height: 15),

          _deviceFeedCard(model),

          const SizedBox(height: 15),

          _informationCard(model),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff1565C0),
                foregroundColor: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.analytics_outlined),
              label: const Text(
                "View Detailed Analysis",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DeviceDetailedAnalysisScreen(machineId: model.machineId),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _deviceIdentityCard(DeviceInfoModel model) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "DEVICE IDENTITY",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            "Device ID",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 4),

           Text(
            model.machineId,
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            "Serial Number",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 4),

           Text(
            model.serialNumber,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 18),

          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: model.machineStatus == "1" ? Colors.green : Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child:  Text(
                model.machineStatus == "1" ? "Online" : "Offline",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _motorHealthCard(DeviceInfoModel model) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        children: [

          const Text(
            "MOTOR HEALTH",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 18),

          const Icon(
            Icons.thermostat,
            color: Colors.green,
            size: 90,
          ),

          const SizedBox(height: 10),

          Text(
            model.motorHealthName == "E"?"Excellent":model.motorHealthName == "G"?"Good":"Poor",
            style: TextStyle(
              color: Colors.green.shade700,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _deviceControlCard(DeviceInfoModel model) {
    // Initialize local switch state from API only once.
    immobilizer ??= model.machineStatus == "1";

    return BlocConsumer<MachineSwitchBloc, MachineSwitchState>(
      bloc: machineSwitchBloc,

      listener: (context, state) {
        state.when(
          loading: (_) {},

          content: (_) {},

          success: (_, message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  message ?? "Switch updated successfully",
                ),
                backgroundColor: Colors.green,
              ),
            );
          },

          failed: (_, message) {
            // API failed → revert the switch
            setState(() {
              immobilizer = !(immobilizer ?? false);
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.red,
              ),
            );
          },
        );
      },

      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: (_) => true,
          orElse: () => false,
        );

        final isOn = immobilizer ?? false;

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(.15),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),

          child: Column(
            children: [
              const Text(
                "DEVICE CONTROL",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                "Immobilize Switch",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isOn
                      ? Colors.green.withOpacity(.08)
                      : Colors.red.withOpacity(.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isOn ? Colors.green : Colors.red,
                  ),
                ),

                child: Row(
                  children: [
                    Icon(
                      isOn ? Icons.lock_open : Icons.lock,
                      color: isOn ? Colors.green : Colors.red,
                    ),

                    const SizedBox(width: 10),

                    Text(
                      isOn ? "Active" : "Inactive",
                      style: TextStyle(
                        color: isOn ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),

                    if (isLoading)
                      const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    else
                      Switch(
                        value: isOn,
                        activeColor: Colors.green,

                        onChanged: (value) async {
                          // Update UI immediately
                          setState(() {
                            immobilizer = value;
                          });

                          // 1 = ON
                          // 0 = OFF
                          final switchStatus = value ? "1" : "0";

                          await machineSwitchBloc.init(
                            model.machineId,
                            switchStatus,
                          );
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  Widget _deviceFeedCard(DeviceInfoModel model) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Device Feed",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 18),

          _feedTile(
            icon: Icons.key,
            iconColor: Colors.orange,
            title: "Total Key Cut",
            value: "${model.deviceFeed?.keyCount ?? 0} nos",
          ),

          const SizedBox(height: 12),

          _feedTile(
            icon: Icons.bolt,
            iconColor: Colors.amber,
            title: "Energy Consumption",
            value: "${model.deviceFeed?.energy ?? 0} kWh",
          ),

          const SizedBox(height: 12),

          _feedTile(
            icon: Icons.access_time_filled,
            iconColor: Colors.indigo,
            title: "Motor Runtime",
            value: "${model.deviceFeed?.runtime ?? 0} hours",
          ),

          const SizedBox(height: 12),

          _feedTile(
            icon: Icons.info,
            iconColor: Colors.blue,
            title: "Version",
            value: model.deviceFeed?.version ?? "0",
          ),
        ],
      ),
    );
  }

  Widget _feedTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [

          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black87,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _informationCard(DeviceInfoModel model) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Information",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 18),

          _infoTile(
            icon: Icons.precision_manufacturing,
            iconColor: Colors.deepPurple,
            background: const Color(0xffF4F0FF),
            title: "Machine Name",
            value: model.deviceInfo?.machineType ?? "Unknown",
          ),

          const SizedBox(height: 12),

          _infoTile(
            icon: Icons.person,
            iconColor: Colors.indigo,
            background: const Color(0xffF3F5FF),
            title: "Customer",
            value: model.deviceInfo?.userName ?? "Unknown",
          ),

          const SizedBox(height: 12),

          _infoTile(
            icon: Icons.location_on,
            iconColor: Colors.red,
            background: const Color(0xffFFF3F5),
            title: "City",
            value: model.deviceInfo?.userCity ?? "Unknown",
          ),

          const SizedBox(height: 12),

          _infoTile(
            icon: Icons.store,
            iconColor: Colors.teal,
            background: const Color(0xffEFFCF8),
            title: "Dealer",
            value: model.deviceInfo?.dealerName ?? "Unknown",
          ),

          const SizedBox(height: 12),

          _infoTile(
            icon: Icons.memory,
            iconColor: Colors.brown,
            background: const Color(0xffF7F5F3),
            title: "Machine Type",
            value: model.deviceInfo?.machineType ?? "Unknown",
          ),
        ],
      ),
    );
  }

  Widget _infoTile({
    required IconData icon,
    required Color iconColor,
    required Color background,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: background.withOpacity(.8),
        ),
      ),
      child: Row(
        children: [

          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 15,
              ),
            ),
          ),

          Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}