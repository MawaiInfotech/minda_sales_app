import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/iot_machine_list_bloc.dart';
import 'package:minda_sales/pages/edit_device_screen.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/iot_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/iot_machine_list_state.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../bloc/Iot_dealer_ls_list_bloc.dart';
import '../bloc/cart_employee_list_bloc.dart';
import '../bloc/feedback_user_type_bloc.dart';
import '../model/cart_employee_list_model.dart';
import '../model/employee_list_model.dart';
import '../model/iot_machine_list_model.dart';
import '../services/feedback_service.dart';
import '../state/cart_employee_list_state.dart';
import 'add_device_screen.dart';
import 'device_information_screen.dart';

class AllDeviceScreen extends StatefulWidget {
  const AllDeviceScreen({super.key});

  @override
  State<AllDeviceScreen> createState() => _AllDeviceScreenState();
}

class _AllDeviceScreenState extends State<AllDeviceScreen> {


  final TextEditingController searchController = TextEditingController();
  List<CartEmployeeListModel> dealerList = [];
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

  CartEmployeeListModel? selectedEmployee;
  CartEmployeeListModel? selectedDealer;
  CartEmployeeListModel? selectedLocksmith;

  String selectedEmployeeCode = "";
  String selectedDealerCode = "";
  String selectedLocksmithCode = "";

  bool get showFilterButton {
    return userType == "E" ||
        userType == "DE" ||
        userType == "SP";
  }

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

  late ProductService productService;
  late FeedbackService feedbackService;
  late FeedbackUserTypeBloc feedbackUserTypeBloc;
  late CartEmployeeListBloc cartEmployeeListBloc;
  late IotDealerLsListBloc iotDealerLsListBloc;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showWifiWarningDialog(context);
    });

    iotService = Provider.of<IotService>(
      context,
      listen: false,
    );

    productService = Provider.of<ProductService>(
      context,
      listen: false,
    );

    feedbackService = Provider.of<FeedbackService>(
      context,
      listen: false,
    );

    feedbackUserTypeBloc =
        FeedbackUserTypeBloc(feedbackService);

    feedbackUserTypeBloc.init();

    cartEmployeeListBloc =
        CartEmployeeListBloc(productService);

    iotDealerLsListBloc =
        IotDealerLsListBloc(iotService);

    iotMachineListBloc =
        IotMachineListBloc(iotService);

    iotMachineListBloc.init("", "");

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
      floatingActionButton:( userType == "LS") ? FloatingActionButton.extended(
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
            iotMachineListBloc.init("", "");
          }
         },
      ): SizedBox(),

      body: _buildBody(),
    );
  }

  BlocConsumer<IotMachineListBloc, IotMachineListState> _buildBody() {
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

          // userType == "E" ? _buildUserTypeDropdown() : const SizedBox(),
          // SizedBox(height: 10,),
          // userType == "E" ? _buildEmployeeListBody() : const SizedBox(),

//SizedBox(height: 10),
          // TextField(
          //   controller: searchController,
          //   decoration: InputDecoration(
          //     isDense: true,
          //     hintText: "Search device...",
          //     filled: true,
          //     fillColor: Colors.white,
          //     prefixIcon: const Icon(Icons.search),
          //     border: OutlineInputBorder(
          //       borderRadius: BorderRadius.circular(8),
          //     ),
          //   ),
          // ),
          // SizedBox(height: 10),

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
              Spacer(),
              if (showFilterButton) ...[
                ElevatedButton.icon(
                  onPressed: _openFilterDialog,
                  icon: const Icon(
                    Icons.filter_alt_outlined,
                    size: 20,
                  ),
                  label: const Text(
                    "Filter",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),

          const SizedBox(height: 10),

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

                            const _HeaderCell("S.No", 30),

                            const _HeaderCell("Machine Name", 100),
                            const _HeaderCell("Firm Name", 100),
                            InkWell(
                              onTap: () => sort("serial", 1),
                              child: const _HeaderCell(
                                "Serial Number",
                                120,
                              ),
                            ),

                            const _HeaderCell("Device ID", 120),

                            const _HeaderCell("Owner", 120),

                            const _HeaderCell("Health", 120),

                            const _HeaderCell("Total Key Cut", 100),

                            const _HeaderCell("Status", 50),

                            const _HeaderCell("Action", 100),
                          ],
                        ),
                      ),

                      Expanded(
                        child: ListView.builder(
                          itemCount: paginatedData.length,
                          itemBuilder: (context, index) {
                            final item = paginatedData[index];

                            return Container(
                              height: 40,
                              color: index.isEven
                                  ? Colors.white
                                  : Colors.grey.shade50,
                              child: Row(
                                children: [

                                  _BodyCell(
                                    "${index + 1}",
                                    30,
                                  ),
                                  SizedBox(
                                    width: 100,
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
                                          item.machineType,
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: Colors.blue,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 11,
                                            decoration: TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  _BodyCell(
                                    item.firm,
                                    100,
                                  ),

                                  SizedBox(
                                    width: 120,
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
                                            fontSize: 11,
                                            decoration: TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  _BodyCell(
                                    item.machineNo,
                                    120,
                                  ),

                                  _BodyCell(
                                    item.owner,
                                    120,
                                  ),

                                  SizedBox(
                                    width: 120,
                                    child: Center(
                                      child: buildHealthBadge(item.motorHealthName),
                                    ),
                                  ),

                                  SizedBox(
                                    width: 100,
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

                                  Center(
                                    child: InkWell(
                                      borderRadius:
                                      BorderRadius.circular(8),
                                      onTap: () async {
                                        final result = await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => EditDeviceScreen(device: item),
                                          ),
                                        );

                                        if (result == true) {
                                          iotMachineListBloc.init("", "");
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.blue.shade50,
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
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

  Future<void> _openFilterDialog() async {
    if (userType == "E") {
      _loadEmployees();
    } else if (userType == "DE" || userType == "SP") {
      await iotDealerLsListBloc.lsList(userCode);
    }

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, dialogSetState) {
            return AlertDialog(
              title: const Text(
                "Filter Devices",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              content: SizedBox(
                width: 450,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    // =========================
                    // EMPLOYEE
                    // =========================
                    if (userType == "E") ...[
                      _buildEmployeeFilterDropdown(
                        onChanged: () {
                          dialogSetState(() {});
                        },
                      ),

                      const SizedBox(height: 15),

                      // =========================
                      // DEALER
                      // =========================
                      _buildDealerFilterDropdown(
                        onChanged: () {
                          dialogSetState(() {});
                        },
                      ),

                      const SizedBox(height: 15),

                      // =========================
                      // LOCKSMITH
                      // =========================
                      _buildLocksmithFilterDropdown(
                        onChanged: () {
                          dialogSetState(() {});
                        },
                      ),
                    ],

                    // =========================
                    // DE / SP
                    // =========================
                    if (userType == "DE" || userType == "SP") ...[
                      _buildLocksmithFilterDropdown(
                        onChanged: () {
                          dialogSetState(() {});
                        },
                      ),
                    ],
                  ],
                ),
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    _clearFilter();

                    // Refresh dialog after clear
                    dialogSetState(() {});

                    Navigator.pop(dialogContext);
                  },
                  child: const Text("Clear"),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    _applyDeviceFilter();
                    Navigator.pop(dialogContext);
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

  Widget _buildEmployeeFilterDropdown({
    VoidCallback? onChanged,
  }) {
    return BlocBuilder<CartEmployeeListBloc, CartEmployeeListState>(
      bloc: cartEmployeeListBloc,
      builder: (context, state) {
        return state.when(
          loading: (_) {
            return _filterDropdown(
              text: "Loading employees...",
              enabled: false,
            );
          },

          content: (list) {
            return _filterDropdown(
              text: selectedEmployee == null
                  ? "Select Employee"
                  : selectedEmployee!.empName,
              enabled: list.isNotEmpty,
              onTap: () {
                _showEmployeeSelectionDialog(
                  list,
                  onChanged: onChanged,
                );
              },
            );
          },

          success: (list) {
            return _filterDropdown(
              text: selectedEmployee == null
                  ? "Select Employee"
                  : selectedEmployee!.empName,
              enabled: list.isNotEmpty,
              onTap: () {
                _showEmployeeSelectionDialog(
                  list,
                  onChanged: onChanged,
                );
              },
            );
          },

          failed: (list, message) {
            return _filterDropdown(
              text: "Unable to load employees",
              enabled: true,
              onTap: _loadEmployees,
            );
          },
        );
      },
    );
  }

  void _loadEmployees() {
    cartEmployeeListBloc.reportList(
      token,
      userCode,
    );
  }

  void _clearFilter() {
    setState(() {
      selectedEmployee = null;
      selectedEmployeeCode = "";

      selectedDealer = null;
      selectedDealerCode = "";

      selectedLocksmith = null;
      selectedLocksmithCode = "";
    });
  }

  void _applyDeviceFilter() {
    debugPrint(
      "========== DEVICE FILTER ==========",
    );

    debugPrint(
      "User Type: $userType",
    );

    debugPrint(
      "Employee Code: $selectedEmployeeCode",
    );

    debugPrint(
      "Dealer Code: $selectedDealerCode",
    );

    debugPrint(
      "Locksmith Code: $selectedLocksmithCode",
    );

    debugPrint(
      "===================================",
    );


  iotMachineListBloc.init(
      selectedDealerCode,
      selectedLocksmithCode,
  );
  //
  }

  Future<void> _showEmployeeSelectionDialog(
      List<CartEmployeeListModel> list, {
        VoidCallback? onChanged,
      }) async {
    final result = await showDialog<CartEmployeeListModel>(
      context: context,
      builder: (context) {
        return _SearchSelectionDialog(
          title: "Select Employee",
          items: list,
          getTitle: (item) => item.empName,
          getSubtitle: (item) => item.empCode,
        );
      },
    );

    if (result == null) return;

    setState(() {
      selectedEmployee = result;
      selectedEmployeeCode = result.empCode;

      selectedDealer = null;
      selectedDealerCode = "";

      selectedLocksmith = null;
      selectedLocksmithCode = "";

      // Clear old dealer list
      dealerList = [];
    });

    onChanged?.call();

    // Employee -> Dealer
    await iotDealerLsListBloc.init(
      selectedEmployeeCode,
    );

    // IMPORTANT:
    // Get dealer list from the Bloc state and store it
    final state = iotDealerLsListBloc.state;

    state.when(
      loading: (_) {},
      content: (list) {
        dealerList = List.from(list);
      },
      success: (list) {
        dealerList = List.from(list);
      },
      failed: (list, message) {
        dealerList = [];
      },
    );

    onChanged?.call();
  }

  Widget _buildDealerFilterDropdown({
    VoidCallback? onChanged,
  }) {
    if (selectedEmployee == null) {
      return _filterDropdown(
        text: "Select Employee first",
        enabled: false,
      );
    }

    // Employee selected but dealers are still loading
    if (dealerList.isEmpty && selectedDealer == null) {
      return _filterDropdown(
        text: "No dealers available",
        enabled: false,
      );
    }

    return _filterDropdown(
      text: selectedDealer == null
          ? "Select Dealer"
          : selectedDealer!.firm.isNotEmpty
          ? selectedDealer!.firm
          : selectedDealer!.name,
      enabled: dealerList.isNotEmpty,
      onTap: () {
        _showDealerSelectionDialog(
          dealerList,
          onChanged: onChanged,
        );
      },
    );
  }

  Future<void> _showDealerSelectionDialog(
      List<CartEmployeeListModel> list, {
        VoidCallback? onChanged,
      }) async {
    final result = await showDialog<CartEmployeeListModel>(
      context: context,
      builder: (context) {
        return _SearchSelectionDialog(
          title: "Select Dealer",
          items: list,
          getTitle: (item) {
            if (item.firm.isNotEmpty) {
              return item.firm;
            }

            return item.name;
          },
          getSubtitle: (item) {
            return "${item.name}  •  ${item.custCode}";
          },
        );
      },
    );

    if (result == null) return;

    setState(() {
      selectedDealer = result;
      selectedDealerCode = result.custCode;

      // Dealer changed -> reset locksmith
      selectedLocksmith = null;
      selectedLocksmithCode = "";
    });

    // Rebuild filter dialog
    onChanged?.call();

    // Dealer -> Locksmith
    await iotDealerLsListBloc.lsList(
      selectedDealerCode,
    );

    // Refresh dialog after locksmith data arrives
    onChanged?.call();
  }

  Widget _buildLocksmithFilterDropdown({
    VoidCallback? onChanged,
  }) {
    final bool isDirectLocksmith =
        userType == "DE" || userType == "SP";

    if (!isDirectLocksmith && selectedDealer == null) {
      return _filterDropdown(
        text: "Select Dealer first",
        enabled: false,
      );
    }

    return BlocBuilder<IotDealerLsListBloc, CartEmployeeListState>(
      bloc: iotDealerLsListBloc,
      builder: (context, state) {
        return state.when(
          loading: (_) {
            return _filterDropdown(
              text: "Loading locksmiths...",
              enabled: false,
            );
          },

          content: (list) {
            return _filterDropdown(
              text: selectedLocksmith == null
                  ? "Select Locksmith"
                  : selectedLocksmith!.userId,
              enabled: list.isNotEmpty,
              onTap: () {
                _showLocksmithSelectionDialog(
                  list,
                  onChanged: onChanged,
                );
              },
            );
          },

          success: (list) {
            return _filterDropdown(
              text: selectedLocksmith == null
                  ? "Select Locksmith"
                  : selectedLocksmith!.userId,
              enabled: list.isNotEmpty,
              onTap: () {
                _showLocksmithSelectionDialog(
                  list,
                  onChanged: onChanged,
                );
              },
            );
          },

          failed: (list, message) {
            return _filterDropdown(
              text: "Unable to load locksmiths",
              enabled: false,
            );
          },
        );
      },
    );
  }

  Future<void> _showLocksmithSelectionDialog(
      List<CartEmployeeListModel> list, {
        VoidCallback? onChanged,
      }) async {
    final result = await showDialog<CartEmployeeListModel>(
      context: context,
      builder: (context) {
        return _SearchSelectionDialog(
          title: "Select Locksmith",
          items: list,
          getTitle: (item) {
            if (item.name.isNotEmpty) {
              return item.name;
            }

            if (item.firm.isNotEmpty) {
              return item.firm;
            }

            return item.userId;
          },
          getSubtitle: (item) {
            return item.userId;
          },
        );
      },
    );

    if (result == null) return;

    setState(() {
      selectedLocksmith = result;
      selectedLocksmithCode = result.userId;
    });

    // Refresh filter dialog
    onChanged?.call();
  }

  Widget _filterDropdown({
    required String text,
    required bool enabled,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: enabled
              ? Colors.white
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: enabled
                ? Colors.grey.shade300
                : Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: enabled
                      ? Colors.black87
                      : Colors.grey,
                ),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down,
              color: enabled
                  ? Colors.black54
                  : Colors.grey,
            ),
          ],
        ),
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

  void _showWifiWarningDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFA000),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.warning_amber_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Device operation active for 15 hours without Wi-Fi connection.',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF9E4100),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Please ensure the device is connected to maintain optimal performance.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFFB65A00),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'OK',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
            fontSize: 11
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
          style: TextStyle(
            fontSize: 10
          ),
        ),
      ),
    );
  }
}

class SearchableEmployeeListNotifier
    extends ValueNotifier<List<EmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
  }

  late List<EmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue
          .where((e) => e.name.toLowerCase().contains(query)
          || e.mobileNo.toLowerCase().contains(query)
          || e.firmName.toLowerCase().contains(query),
      )
          .toList();
    }
    notifyListeners();
  }
}

class _SearchSelectionDialog extends StatefulWidget {
  const _SearchSelectionDialog({
    required this.title,
    required this.items,
    required this.getTitle,
    required this.getSubtitle,
  });

  final String title;
  final List<CartEmployeeListModel> items;

  final String Function(CartEmployeeListModel) getTitle;
  final String Function(CartEmployeeListModel) getSubtitle;

  @override
  State<_SearchSelectionDialog> createState() =>
      _SearchSelectionDialogState();
}

class _SearchSelectionDialogState
    extends State<_SearchSelectionDialog> {
  late List<CartEmployeeListModel> filteredList;

  @override
  void initState() {
    super.initState();

    filteredList = List.from(widget.items);
  }

  void _search(String value) {
    final query = value.trim().toLowerCase();

    setState(() {
      if (query.isEmpty) {
        filteredList = List.from(widget.items);
      } else {
        filteredList = widget.items.where((item) {
          final title =
          widget.getTitle(item).toLowerCase();

          final subtitle =
          widget.getSubtitle(item).toLowerCase();

          return title.contains(query) ||
              subtitle.contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      title: Text(
        widget.title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      content: SizedBox(
        width: 450,
        height: 450,
        child: Column(
          children: [
            TextField(
              onChanged: _search,
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(
                  Icons.search,
                ),
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: filteredList.isEmpty
                  ? const Center(
                child: Text(
                  "No data found",
                ),
              )
                  : ListView.separated(
                itemCount: filteredList.length,
                separatorBuilder: (_, __) =>
                const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item =
                  filteredList[index];

                  return ListTile(
                    title: Text(
                      widget.getTitle(item),
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      widget.getSubtitle(item),
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                    ),
                    onTap: () {
                      Navigator.pop(
                        context,
                        item,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}