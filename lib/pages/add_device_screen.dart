import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/add_device_bloc.dart';
import 'package:minda_sales/bloc/iot_dealer_list_bloc.dart';
import 'package:minda_sales/state/iot_dealer_list_state.dart';
import 'package:minda_sales/state/otp_verify_state.dart';
import 'package:provider/provider.dart';
import 'package:dropdown_search/dropdown_search.dart';
import '../model/iot_dealer_list_model.dart';
import '../services/iot_service.dart';
import '../themes/app_colors.dart';

class AddDeviceScreen extends StatefulWidget {
  const AddDeviceScreen({super.key});

  @override
  State<AddDeviceScreen> createState() => _AddDeviceScreenState();
}

class _AddDeviceScreenState extends State<AddDeviceScreen> {
  final _formKey = GlobalKey<FormState>();

  IotDealerListModel? selectedDealer;

  final dealerSearchController = TextEditingController();

  final TextEditingController serialController = TextEditingController();
  final TextEditingController deviceIdController = TextEditingController();

  final TextEditingController motorHealthController = TextEditingController();
  final TextEditingController flatHealthController = TextEditingController();
  final TextEditingController bitHealthController = TextEditingController();
  final TextEditingController machineTypeController = TextEditingController();

  String? selectedMachine;

  final List<String> machineTypes = [
    "DUO IQ",
    "Twister II",
    "DUO IQ Pro",
    "Twister X",
  ];

  final List<String> dealers = [
    "ABC Enterprises",
    "XYZ Tools",
    "Minda Sales",
    "Raj Motors",
    "Sharma Dealer",
  ];

  late IotService iotService;
  late IotDealerListBloc iotDealerListBloc;
  late AddDeviceBloc addDeviceBloc;

  @override
  void initState() {
    super.initState();
    iotService = Provider.of<IotService>(context, listen: false);
    iotDealerListBloc = IotDealerListBloc(iotService);
    iotDealerListBloc.init();
    addDeviceBloc = AddDeviceBloc(iotService);
  }

  @override
  void dispose() {
    serialController.dispose();
    deviceIdController.dispose();
    motorHealthController.dispose();
    flatHealthController.dispose();
    bitHealthController.dispose();
    machineTypeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool mobile = MediaQuery.of(context).size.width < 700;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            //   padding: const EdgeInsets.all(20),

            child: Container(
              width: mobile ? double.infinity : 700,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.15),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// HEADER
                    Container(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Container(
                            height: 54,
                            width: 54,
                            decoration: BoxDecoration(
                              color: AppColors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Add New Device",
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Enter device details below",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                    ),

                    Divider(
                      color: Colors.grey.shade300,
                      height: 1,
                    ),

                    const SizedBox(height: 25),

                    /// DEVICE INFO TITLE
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Row(
                        children: [
                           Icon(
                            Icons.info,
                            color: AppColors.red,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Device Information",
                            style: TextStyle(
                              color: AppColors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: mobile
                          ? Column(
                              children: [
                                buildSerialField(),
                                const SizedBox(height: 18),
                                buildDeviceIdField(),
                                const SizedBox(height: 18),
                                buildMachineDropdown(),
                                const SizedBox(height: 18),
                                _buildDealerDropdown(),
                              ],
                            )
                          : Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: buildSerialField(),
                                    ),
                                    const SizedBox(width: 20),
                                    Expanded(
                                      child: buildDeviceIdField(),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                Row(
                                  children: [
                                    Expanded(
                                      child: buildMachineDropdown(),
                                    ),
                                    const SizedBox(width: 20),
                                    Expanded(
                                      child: _buildDealerDropdown(),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                    ),

                    const SizedBox(height: 35),

                    Divider(
                      color: Colors.grey.shade300,
                      height: 1,
                    ),

                    const SizedBox(height: 25),

                    /// HEALTH TITLE
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Row(
                        children: [
                           Icon(
                            Icons.favorite,
                            color: AppColors.red,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Health Metrics",
                            style: TextStyle(
                              color: AppColors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: mobile
                          ? Column(
                              children: [
                                buildHealthField(
                                  controller: motorHealthController,
                                  label: "Motor Health",
                                  icon: Icons.settings,
                                ),
                                const SizedBox(height: 18),
                                buildHealthField(
                                  controller: flatHealthController,
                                  label: "Flat Cutter Health",
                                  icon: Icons.build,
                                ),
                                const SizedBox(height: 18),
                                buildHealthField(
                                  controller: bitHealthController,
                                  label: "Bit Cutter Health",
                                  icon: Icons.construction,
                                ),
                              ],
                            )
                          : Row(
                              children: [
                                Expanded(
                                  child: buildHealthField(
                                    controller: motorHealthController,
                                    label: "Motor Health",
                                    icon: Icons.settings,
                                  ),
                                ),
                                const SizedBox(width: 18),
                                Expanded(
                                  child: buildHealthField(
                                    controller: flatHealthController,
                                    label: "Flat Cutter Health",
                                    icon: Icons.build,
                                  ),
                                ),
                                const SizedBox(width: 18),
                                Expanded(
                                  child: buildHealthField(
                                    controller: bitHealthController,
                                    label: "Bit Cutter Health",
                                    icon: Icons.construction,
                                  ),
                                ),
                              ],
                            ),
                    ),

                    const SizedBox(height: 30),

                    Divider(
                      color: Colors.grey.shade300,
                      height: 1,
                    ),

                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.close,color: Colors.white,),
                            label: const Text("CANCEL",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(120, 48),
                              backgroundColor: AppColors.red,

                            ),
                          ),
                          const SizedBox(width: 15),
                          _buildSubmit()
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Implement in Part 2

  Widget buildSerialField() {
    return TextFormField(
      controller: serialController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: "Serial Number",
        hintText: "Enter serial number",
        prefixIcon: const Icon(Icons.numbers),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: Color(0xff1976D2),
            width: 2,
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Required";
        }
        return null;
      },
    );
  }

  Widget buildDeviceIdField() {
    return TextFormField(
      controller: deviceIdController,
      decoration: InputDecoration(
        labelText: "Device ID",
        hintText: "Enter device ID",
        prefixIcon: const Icon(Icons.qr_code),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: Color(0xff1976D2),
            width: 2,
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Required";
        }
        return null;
      },
    );
  }

  // Widget buildMachineDropdown() {
  //   return DropdownButtonFormField<String>(
  //     value: selectedMachine,
  //     decoration: InputDecoration(
  //       labelText: "Machine Type",
  //       prefixIcon: const Icon(Icons.precision_manufacturing),
  //       border: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8),
  //       ),
  //       enabledBorder: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8),
  //         borderSide: BorderSide(color: Colors.grey.shade400),
  //       ),
  //       focusedBorder: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8),
  //         borderSide: const BorderSide(
  //           color: Color(0xff1976D2),
  //           width: 2,
  //         ),
  //       ),
  //     ),
  //     items: machineTypes.map((item) {
  //       return DropdownMenuItem(
  //         value: item,
  //         child: Text(item),
  //       );
  //     }).toList(),
  //     onChanged: (value) {
  //       setState(() {
  //         selectedMachine = value;
  //       });
  //     },
  //     validator: (value) {
  //       if (value == null) {
  //         return "Required";
  //       }
  //       return null;
  //     },
  //   );
  // }

  Widget buildMachineDropdown() {
    return TextFormField(
      controller: machineTypeController,
      decoration: InputDecoration(
        labelText: "Machine Type",
        hintText: "Enter machine type",
        prefixIcon: const Icon(
          Icons.keyboard,
          color: Colors.grey,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Colors.grey.shade400,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Colors.grey.shade400,
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
            color: Color(0xff1976D2),
            width: 2,
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Please enter machine type";
        }
        return null;
      },
    );
  }



  Widget buildHealthField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(3),
      ],
      decoration: InputDecoration(
        labelText: label,
        hintText: "0-100",
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: Color(0xff1976D2),
            width: 2,
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Required";
        }

        final number = int.tryParse(value);

        if (number == null || number < 0 || number > 100) {
          return "Enter value between 0 and 100";
        }

        return null;
      },
    );
  }

  Widget _buildDealerDropdown() {
    return BlocConsumer<IotDealerListBloc, IotDealerListState>(
      bloc: iotDealerListBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildDealerLoading,
            content: _buildDealerContent,
            success: _buildDealerContent,
            failed: (form, __) => _buildDealerContent(form));
      },
    );
  }

  Widget _buildDealerLoading(List<IotDealerListModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildDealerContent(List<IotDealerListModel> model) {
    return DropdownSearch<IotDealerListModel>(
      items: (filter, infiniteScrollProps) async => model,

      selectedItem: selectedDealer,

      compareFn: (a, b) => a.dealerId == b.dealerId,

      itemAsString: (item) => item.dealerName,

      decoratorProps: DropDownDecoratorProps(
        decoration: InputDecoration(
          labelText: "Dealer List",
          hintText: "Select Dealer",
          prefixIcon: const Icon(Icons.store),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      popupProps: PopupProps.dialog(
        showSearchBox: true,

        dialogProps: DialogProps(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 40,
          ),
        ),

        searchFieldProps: TextFieldProps(
          decoration: InputDecoration(
            hintText: "Search Dealer",
            prefixIcon: const Icon(
              Icons.search,
              size: 30,
              color: Colors.grey,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

        containerBuilder: (context, popupWidget) {
          return Container(
            height: MediaQuery.of(context).size.height * 0.75,
            width: MediaQuery.of(context).size.width * 0.95,

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),

            child: Column(
              children: [

                // HEADER
                Container(
                  height: 70,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: const BoxDecoration(
                    color: Color(0xff1976D2),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),

                  child: Row(
                    children: [

                      const Expanded(
                        child: Text(
                          "Select Dealer",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 30,
                        ),

                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),


                // SEARCH + LIST
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: popupWidget,
                  ),
                ),


                // CLOSE BUTTON
                // Padding(
                //   padding: const EdgeInsets.only(
                //     right: 18,
                //     bottom: 18,
                //   ),
                //
                //   child: Align(
                //     alignment: Alignment.centerRight,
                //
                //     child: OutlinedButton(
                //       style: OutlinedButton.styleFrom(
                //         minimumSize: const Size(120, 45),
                //
                //         side: const BorderSide(
                //           color: Color(0xff1976D2),
                //           width: 2,
                //         ),
                //
                //         shape: RoundedRectangleBorder(
                //           borderRadius: BorderRadius.circular(6),
                //         ),
                //       ),
                //
                //       onPressed: () {
                //         Navigator.pop(context);
                //       },
                //
                //       child: const Text(
                //         "CLOSE",
                //         style: TextStyle(
                //           color: Color(0xff1976D2),
                //           fontSize: 16,
                //         ),
                //       ),
                //     ),
                //   ),
                // ),

              ],
            ),
          );
        },


        itemBuilder: (context, item, isSelected, isDisabled) {
          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 18,
            ),

            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Color(0xffeeeeee),
                ),
              ),
            ),

            child: Text(
              item.dealerName,

              style: const TextStyle(
                fontSize: 18,
                color: Color(0xff333333),
              ),
            ),
          );
        },
      ),


      onSelected: (value) {
        setState(() {
          selectedDealer = value;
        });
      },


      validator: (value) {
        if (value == null) {
          return "Please select dealer";
        }
        return null;
      },
    );
  }

  _buildSubmit() {
    return BlocConsumer<AddDeviceBloc, OtpVerifyState>(
        bloc: addDeviceBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(message ?? "Something")));

               Navigator.pop(context,true);
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(
                      message,
                      style: TextStyle(color: AppColors.white),
                    )));
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return const Center(child: CircularProgressIndicator());
          }, orElse: () {
            return  ElevatedButton.icon(
              onPressed: () async {
                await addDeviceBloc.init(
                  "",
                  serialController.text,
                  deviceIdController.text,
                  machineTypeController.text,
                  motorHealthController.text,
                  flatHealthController.text,
                  bitHealthController.text,
                  selectedDealer?.dealerId ?? "",
                );
              },
              icon: const Icon(Icons.add),
              label: const Text("ADD DEVICE"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(150, 48),
                backgroundColor: const Color(0xff1976D2),
                foregroundColor: Colors.white,
              ),
            );


          });
        });
  }
}
