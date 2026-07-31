import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/iot_machine_list_bloc.dart';
import 'package:minda_sales/pages/edit_device_screen.dart';
import 'package:minda_sales/services/iot_service.dart';
import 'package:minda_sales/state/iot_machine_list_state.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../model/iot_machine_list_model.dart';
import 'add_device_screen.dart';
import 'device_information_screen.dart';

class AllDeviceScreen extends StatefulWidget {
  const AllDeviceScreen({super.key});

  @override
  State<AllDeviceScreen> createState() => _AllDeviceScreenState();
}

class _AllDeviceScreenState extends State<AllDeviceScreen> {
  final TextEditingController searchController = TextEditingController();

  List<IotMachineListModel> allDevices = [];
  List<IotMachineListModel> filteredDevices = [];

  int currentPage = 0;
  int rowsPerPage = 10;

  bool sortAscending = true;
  int? sortColumnIndex;

  String selectedEntry = "10";

  final List<String> entries = [
    "10",
    "25",
    "50",
    "100",
  ];



  void _searchDevice() {
    final query = searchController.text.trim().toLowerCase();

    setState(() {
      if (query.isEmpty) {
        filteredDevices = List.from(allDevices);
      } else {
        filteredDevices = allDevices.where((device) {
          return device.machineSlno
              .toLowerCase()
              .contains(query) ||
              device.machineNo
                  .toLowerCase()
                  .contains(query) ||
              device.owner
                  .toLowerCase()
                  .contains(query);
        }).toList();
      }

      currentPage = 0;
    });
  }

  void sort(String key, int columnIndex) {
    setState(() {
      sortColumnIndex = columnIndex;
      sortAscending = !sortAscending;

      filteredDevices.sort((a, b) {
        dynamic valueA;
        dynamic valueB;

        switch (key) {
          case "serial":
            valueA = a.machineSlno;
            valueB = b.machineSlno;
            break;

          case "deviceId":
            valueA = a.machineNo;
            valueB = b.machineNo;
            break;

          case "owner":
            valueA = a.owner;
            valueB = b.owner;
            break;

          case "health":
            valueA = a.motorHealth;
            valueB = b.motorHealth;
            break;

          case "keys":
            valueA = a.keyCount;
            valueB = b.keyCount;
            break;

          default:
            valueA = "";
            valueB = "";
        }

        if (valueA is num && valueB is num) {
          return sortAscending
              ? valueA.compareTo(valueB)
              : valueB.compareTo(valueA);
        }

        return sortAscending
            ? valueA.toString().compareTo(valueB.toString())
            : valueB.toString().compareTo(valueA.toString());
      });
    });
  }

  int get totalPages =>
      (filteredDevices.length / rowsPerPage).ceil();

  List<IotMachineListModel> get paginatedData {
    int start = currentPage * rowsPerPage;
    int end = start + rowsPerPage;

    if (end > filteredDevices.length) {
      end = filteredDevices.length;
    }

    return filteredDevices.sublist(start, end);
  }

  late IotService iotService;
  late IotMachineListBloc iotMachineListBloc;

  @override
  void initState() {
    super.initState();
    iotService = Provider.of<IotService>(context, listen: false);
    iotMachineListBloc = IotMachineListBloc(iotService);
    iotMachineListBloc.init();

    searchController.addListener(_searchDevice);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6F9),

      appBar: AppTopBar("All Devices"),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.red,
        foregroundColor: Colors.white,
        elevation: 6,
        icon: const Icon(Icons.add),
        label: const Text(
          "Add Device",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddDeviceScreen(),
            ),
          );

          if (result == true) {
            iotMachineListBloc.init();
          }
         },
      ),

      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<IotMachineListBloc, IotMachineListState>(
      bloc: iotMachineListBloc,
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

  Widget _buildLoading(List<IotMachineListModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<IotMachineListModel> model) {

    if (allDevices.isEmpty || allDevices.length != model.length) {
      allDevices = List.from(model);
      filteredDevices = List.from(model);
    }
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [

          /// Top Toolbar
          // ElevatedButton.icon(
          //   style: ElevatedButton.styleFrom(
          //     backgroundColor: Colors.blue,
          //     foregroundColor: Colors.white,
          //     padding: const EdgeInsets.symmetric(
          //       horizontal: 20,
          //       vertical: 15,
          //     ),
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(10),
          //     ),
          //   ),
          //   onPressed: () {},
          //   icon: const Icon(Icons.add),
          //   label: const Text("ADD DEVICE"),
          // ),

          //  const SizedBox(height: 20),


          TextField(
            controller: searchController,
            decoration: InputDecoration(
              isDense: true,
              hintText: "Search device...",
              filled: true,
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          SizedBox(height: 20),

          /// Show Entries
          Row(
            children: [

              const Text("Show"),

              const SizedBox(width: 10),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButton<String>(
                  value: selectedEntry,
                  underline: const SizedBox(),
                  items: entries.map((e) {
                    return DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    );
                  }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedEntry = value!;
                        rowsPerPage = int.parse(value);
                        currentPage = 0;
                      });
                    }
                ),
              ),

              const SizedBox(width: 10),

              const Text("entries"),
            ],
          ),

          const SizedBox(height: 20),

          /// White Container
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(.15),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),

              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: 1000,
                  child: Column(
                    children: [

                      // Table Header
                      Container(
                        height: 55,
                        decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(14),
                            topRight: Radius.circular(14),
                          ),
                        ),
                        child: Row(
                          children: [

                            const _HeaderCell("S.No", 40),

                            InkWell(
                              onTap: () => sort("serial", 1),
                              child: const _HeaderCell(
                                "Serial Number",
                                150,
                              ),
                            ),

                            const _HeaderCell("Device ID", 150),

                            const _HeaderCell("Owner", 150),

                            const _HeaderCell("Health", 150),

                            const _HeaderCell("Total Key Cut", 130),

                            const _HeaderCell("Status", 50),

                            const Expanded(
                              child: Center(
                                child: Text(
                                  "Action",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: ListView.builder(
                          itemCount: paginatedData.length,
                          itemBuilder: (context, index) {
                            final item = paginatedData[index];

                            return Container(
                              height: 65,
                              color: index.isEven
                                  ? Colors.white
                                  : Colors.grey.shade50,
                              child: Row(
                                children: [

                                  _BodyCell(
                                    "${index + 1}",
                                    40,
                                  ),

                                  SizedBox(
                                    width: 150,
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => DeviceInformationScreen(
                                              machineId: item.machineNo, // or item.machineSlno
                                            ),
                                          ),
                                        );
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                        child: Text(
                                          item.machineSlno,
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: Colors.blue,
                                            fontWeight: FontWeight.w600,
                                            decoration: TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  _BodyCell(
                                    item.machineNo,
                                    150,
                                  ),

                                  _BodyCell(
                                    item.owner,
                                    150,
                                  ),

                                  SizedBox(
                                    width: 150,
                                    child: Center(
                                      child: buildHealthBadge(item.motorHealthName),
                                    ),
                                  ),

                                  SizedBox(
                                    width: 130,
                                    child: Center(
                                      child: Text(
                                        item.keyCount,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(
                                    width: 50,
                                    child: Center(
                                      child: Icon(
                                        Icons.circle,
                                        size: 14,
                                        color: item.status == "1"
                                            ? Colors.green
                                            : Colors.red,
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    child: Center(
                                      child: InkWell(
                                        borderRadius:
                                        BorderRadius.circular(8),
                                        onTap: () async {
                                          final result = await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => EditDeviceScreen(device: model[index]),
                                            ),
                                          );

                                          if (result == true) {
                                            iotMachineListBloc.init();
                                          }
                                        },
                                        child: Container(
                                          padding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.shade50,
                                            borderRadius:
                                            BorderRadius.circular(8),
                                          ),
                                          child: const Row(
                                            mainAxisSize:
                                            MainAxisSize.min,
                                            children: [

                                              Icon(
                                                Icons.edit,
                                                size: 18,
                                                color: Colors.blue,
                                              ),

                                              SizedBox(width: 5),

                                              Text(
                                                "Edit",
                                                style: TextStyle(
                                                  color: Colors.blue,
                                                  fontWeight:
                                                  FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          children: [

                            Text(
                              "Showing ${currentPage * rowsPerPage + 1} - "
                                  "${(currentPage * rowsPerPage +
                                  paginatedData.length)} "
                                  "of ${filteredDevices.length}",
                            ),

                            const Spacer(),

                            ElevatedButton(

                              onPressed: currentPage == 0
                                  ? null
                                  : () {
                                setState(() {
                                  currentPage--;
                                });
                              },

                              child: const Text("Previous"),
                            ),

                            const SizedBox(width: 10),

                            Text(
                              "${currentPage + 1} / $totalPages",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(width: 10),

                            ElevatedButton(

                              onPressed: currentPage == totalPages - 1
                                  ? null
                                  : () {
                                setState(() {
                                  currentPage++;
                                });
                              },

                              child: const Text("Next"),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildHealthBadge(String health) {
    Color color;
    IconData icon;
    String text;

    switch (health.toUpperCase()) {
      case "E":
        color = Colors.green;
        icon = Icons.favorite;
        text = "Excellent";
        break;

      case "G":
        color = Colors.orange;
        icon = Icons.thumb_up;
        text = "Good";
        break;

      case "P":
        color = Colors.red;
        icon = Icons.warning;
        text = "Poor";
        break;

      default:
        color = Colors.grey;
        icon = Icons.help;
        text = "Unknown";
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

}

class _HeaderCell extends StatelessWidget {
  final String title;
  final double width;

  const _HeaderCell(this.title, this.width);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Center(
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _BodyCell extends StatelessWidget {
  final String value;
  final double width;

  const _BodyCell(this.value, this.width);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}