import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/submit_service_report_bloc.dart';
import 'package:minda_sales/bloc/visit_type_bloc.dart';
import 'package:minda_sales/model/complain_subtype_model.dart';
import 'package:minda_sales/model/sub_category_model.dart';
import 'package:minda_sales/pages/service_otp_verify_screen.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/complain_subtype_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:signature/signature.dart';

import '../bloc/employee_list_bloc.dart';
import '../bloc/feedback_user_type_bloc.dart';
import '../bloc/service_user_data_bloc.dart';
import '../model/employee_list_model.dart';
import '../model/feedback_user_type_model.dart';
import '../model/profile_model.dart';
import '../prefbox.dart';
import '../services/feedback_service.dart';
import '../state/employee_list_state.dart';
import '../state/feedback_user_type_state.dart';
import '../state/profile_state.dart';
import '../state/submit_service_report_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ServiceReportScreen extends StatefulWidget {
  const ServiceReportScreen({super.key});

  @override
  State<ServiceReportScreen> createState() => _ServiceReportScreenState();
}

class _ServiceReportScreenState extends State<ServiceReportScreen> {
  final _formKey = GlobalKey<FormState>();

  final ImagePicker _picker = ImagePicker();

//---------------- REPORT ----------------

  final reportNo = TextEditingController();
  final engineerName = TextEditingController();

  DateTime reportDate = DateTime.now();

//---------------- CUSTOMER ----------------

  final customerName = TextEditingController();
  final address = TextEditingController();
  final city = TextEditingController();

  final contactPerson = TextEditingController();
  final designation = TextEditingController();

  final mobile = TextEditingController();
  final email = TextEditingController();
  final telephone = TextEditingController();

//---------------- MACHINE ----------------

  final make = TextEditingController();
  final modelName = TextEditingController();
  final modelNo = TextEditingController();
  final machineType = TextEditingController();
  final serialNo = TextEditingController();
  final others = TextEditingController();

//---------------- WARRANTY ----------------

  bool underWarranty = false;
  bool underAMC = false;

  final amcVisit = TextEditingController();

  //---------------- CHARGEABLE ----------------

  bool isChargeable = false; // Default = No
  final chargeDetails = TextEditingController();

//---------------- VISIT ----------------

  String visitType = "Service";

  final complaint = TextEditingController();
  final natureWork = TextEditingController();

  final engineerRemarks = TextEditingController();
  final customerRemarks = TextEditingController();

  final furtherAction = TextEditingController();
  final actionPlan = TextEditingController();

  DateTime? targetDate;
  DateTime? serviceDate;

  XFile? beforeServiceImage;
  XFile? afterServiceImage;
  File? engineerSignature;
  File? customerSignature;
  XFile? serialNoImage;

  bool declaration = false;

  final targetDateController = TextEditingController();
  final serviceDateController = TextEditingController();

  ValueNotifier<String> userTypeName = ValueNotifier("Select User Type");
  ValueNotifier<String> userTypeCode = ValueNotifier("");
  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");
  ValueNotifier<String> visitTypeName = ValueNotifier("Select Visit Type");
  ValueNotifier<String> visitTypeCode = ValueNotifier("");
  ValueNotifier<String> machineTypeName =
  ValueNotifier("Select Machine Type");
  ValueNotifier<String> machineTypeCode =
  ValueNotifier("");

  ValueNotifier<String> furtherActionName =
  ValueNotifier("Select Further Action");
  ValueNotifier<String> furtherActionCode =
  ValueNotifier("");

  late ProductService productService;
  late FeedbackService feedbackService;
  late ServiceReportService serviceReportService;

  late FeedbackUserTypeBloc feedbackUserTypeBloc;
  late EmployeeListBloc employeeListBloc;
  late VisitTypeBloc visitTypeBloc;
  late VisitTypeBloc machineTypeBloc;
  late VisitTypeBloc furtherActionBloc;
  late SubmitServiceReportBloc submitServiceReportBloc;
  late ServiceUserDataBloc serviceUserDataBloc;

  @override
  void initState() {
    super.initState();
    productService = Provider.of<ProductService>(context, listen: false);
    feedbackService = Provider.of<FeedbackService>(context, listen: false);
    serviceReportService =
        Provider.of<ServiceReportService>(context, listen: false);

    feedbackUserTypeBloc = FeedbackUserTypeBloc(feedbackService);
    feedbackUserTypeBloc.init();
    employeeListBloc = EmployeeListBloc(productService);
    visitTypeBloc = VisitTypeBloc(serviceReportService);
    visitTypeBloc.init("Service_Form");

    machineTypeBloc = VisitTypeBloc(serviceReportService);
    machineTypeBloc.init("Machine_type");

    furtherActionBloc = VisitTypeBloc(serviceReportService);
    furtherActionBloc.init("Further_info");
    submitServiceReportBloc = SubmitServiceReportBloc(serviceReportService);
    serviceUserDataBloc = ServiceUserDataBloc(serviceReportService);

    serviceDate = DateTime.now();
    serviceDateController.text = DateFormat('yyyy-MM-dd').format(serviceDate!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F4F5),
      appBar: AppTopBar("Service Report"),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildUserTypeDropdown(),

                  _buildEmployeeListBody(),

                  //   const SizedBox(height: 15),

                  // Current Date (Read Only)
                  Container(
                    margin: const EdgeInsets.only(top: 18),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(10),
                      // border: Border.all(
                      //   color: Colors.red.shade200,
                      // ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.shade100.withOpacity(.35),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.red.shade100,
                          child: Icon(
                            Icons.today,
                            color: Colors.red.shade700,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Current Date",
                                style: TextStyle(
                                  color: Colors.red.shade400,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                DateFormat("yyyy-MM-dd").format(DateTime.now()),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // const SizedBox(height: 15),

                  // Target Date
                  InkWell(
                    onTap: pickServiceDate,
                    child: Container(
                      margin: const EdgeInsets.only(top: 18),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.red.shade200,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.shade100.withOpacity(.35),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.red.shade100,
                            child: Icon(
                              Icons.calendar_month,
                              color: Colors.red.shade700,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Service Date",
                                  style: TextStyle(
                                    color: Colors.red.shade400,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  serviceDateController.text.isEmpty
                                      ? "Select Date"
                                      : DateFormat("yyyy-MM-dd")
                                          .format(serviceDate!),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.red.shade700,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),

            card(
              _buildCustInfoBody(),
            ),
            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title("Machine Details", Icons.precision_manufacturing),
                  field(label: "Model Name", controller: modelName),
                  SizedBox(height: 15,),
                  _buildMachineTypeDropdown(),
                  field(label: "Serial Number*", controller: serialNo),


                  field(label: "Remarks", controller: others),
                  SizedBox(height: 10,),
                  uploadCard(
                    title: "Image of machine lable",
                    image: serialNoImage,
                    onTap: () {
                      showImagePicker("serial");
                    },
                  ),
                ],
              ),
            ),
//================ WARRANTY DETAILS =================

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title("Warranty Details", Icons.verified),

                  const SizedBox(height: 20),

                  SwitchListTile(
                    value: underWarranty,
                    title: const Text("Under Warranty"),
                    onChanged: (v) {
                      setState(() {
                        underWarranty = v;
                      });
                    },
                  ),

                  SwitchListTile(
                    value: underAMC,
                    title: const Text("Under AMC"),
                    onChanged: (v) {
                      setState(() {
                        underAMC = v;
                      });
                    },
                  ),

                  field(
                    label: "AMC Visit Number",
                    controller: amcVisit,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Is this visit/service Chargeable?",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<bool>(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: const Text("No"),
                          value: false,
                          groupValue: isChargeable,
                          activeColor: Colors.red,
                          onChanged: (value) {
                            setState(() {
                              isChargeable = false;
                              chargeDetails.clear();
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<bool>(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: const Text("Yes"),
                          value: true,
                          groupValue: isChargeable,
                          activeColor: Colors.red,
                          onChanged: (value) {
                            setState(() {
                              isChargeable = true;
                            });
                          },
                        ),
                      ),
                    ],
                  ),

                  if (isChargeable)
                    field(
                      label: "Charge Details",
                      controller: chargeDetails,
                      lines: 2,
                    ),
                ],
              ),
            ),
//================ TYPE OF VISIT =================

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title("Type Of Visit", Icons.engineering),
                  const SizedBox(height: 20),
                  _buildVisitTypeDropdown(),
                ],
              ),
            ),

//================ COMPLAINT =================

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title("Complaint Description", Icons.report_problem),
                  field(
                    label: "Details",
                    controller: complaint,
                    lines: 3,
                  ),
                ],
              ),
            ),

// //================ NATURE OF WORK =================
//
//             card(
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   title("Nature Of Work Done", Icons.build),
//                   field(
//                     label: "Nature Of Work",
//                     controller: natureWork,
//                     lines: 3,
//                   ),
//                 ],
//               ),
//             ),

//================ ENGINEER REMARKS =================

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title("Engineer Remarks", Icons.person),
                  field(
                    label: "Remarks By Engineer",
                    controller: engineerRemarks,
                    lines: 3,
                  ),
                ],
              ),
            ),

//================ CUSTOMER REMARKS =================

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title("Customer Remarks", Icons.people),
                  field(
                    label: "Remarks By Customer",
                    controller: customerRemarks,
                    lines: 3,
                  ),
                ],
              ),
            ),

//================ FURTHER ACTION =================

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title("Further Action", Icons.assignment),
                 SizedBox(height: 15,),
                 _buildFurtherActionDropdown(),
                  // const SizedBox(height: 20),
                  // InkWell(
                  //   onTap: pickTargetDate,
                  //   child: Container(
                  //     padding: const EdgeInsets.all(15),
                  //     decoration: BoxDecoration(
                  //       color: Colors.red.shade50,
                  //       borderRadius: BorderRadius.circular(15),
                  //     ),
                  //     child: Row(
                  //       children: [
                  //          Icon(Icons.calendar_today,
                  //         color:  Colors.red.shade700,),
                  //         const SizedBox(width: 10),
                  //         Text(
                  //           serviceDate == null
                  //               ? "Select Service Date"
                  //               : DateFormat("yyyy-MM-dd").format(serviceDate!),
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  field(
                    label: "Action Plan",
                    controller: actionPlan,
                    lines: 3,
                  ),
                ],
              ),
            ),

            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title(
                    "Service Images",
                    Icons.camera_alt,
                  ),
                  const SizedBox(height: 20),
                  uploadCard(
                    title: "Before Service Image",
                    image: beforeServiceImage,
                    onTap: () {
                      showImagePicker(
                        "before",
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  uploadCard(
                    title: "After Service Image",
                    image: afterServiceImage,
                    onTap: () {
                      pickImage(
                        isCamera: true,
                        type: "after",
                      );
                    },
                  ),
                ],
              ),
            ),
            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title(
                    "Declaration",
                    Icons.verified_user,
                  ),
                  CheckboxListTile(
                    activeColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    value: declaration,
                    onChanged: (v) {
                      setState(() {
                        declaration = v!;
                      });
                    },
                    title: const Text(
                      "Customer confirms that the service has been completed successfully.",
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            _buildSubmit(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  _buildSubmit() {
    return BlocConsumer<SubmitServiceReportBloc, SubmitServiceReportState>(
        bloc: submitServiceReportBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message, id, mobile) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(message ?? "Something")));

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ServiceOtpVerifyScreen(
                      reportId: id.toString(),
                      mobileNumber: mobile ?? "",
                    ),
                  ),
                );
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
            return SizedBox(
              height: 58,
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  elevation: 8,
                  shadowColor: Colors.red.shade300,
                  backgroundColor: const Color(0xffB71C1C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    if (!declaration) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please accept declaration"),
                        ),
                      );

                      return;
                    }
                    await submitServiceReportBloc.init(
                      token,
                      userCode,
                      custCode.value,
                      userTypeCode.value,
                      mobile.text,
                      address.text,
                      modelName.text,
                      serialNo.text,
                      "",
                      "",
                      "",
                      "",
                      "",
                      DateFormat("yyyy-MM-dd").format(DateTime.now()),
                      serviceDateController.text,
                      designation.text,
                      email.text,
                      "SILCA",
                      machineTypeCode.value,
                      "",
                      others.text,
                      underWarranty ? "Y" : "N",
                      underAMC ? "Y" : "N",
                      amcVisit.text,
                      visitTypeCode.value,
                      complaint.text,
                      engineerRemarks.text,
                      customerRemarks.text,
                      furtherActionCode.value,
                      "",
                      actionPlan.text,
                      serialNoImage?.path ?? "",
                      beforeServiceImage?.path ?? "",
                      afterServiceImage?.path ?? "",
                        isChargeable ? "Y" : "N",
                        chargeDetails.text
                    );
                  }
                },
                icon: const Icon(Icons.save),
                label: const Text(
                  "SUBMIT SERVICE REPORT",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
            //
            //   Padding(
            //   padding: EdgeInsets.all(10.dw),
            //   child: ElevatedButton(
            //       style: ElevatedButton.styleFrom(
            //           backgroundColor: AppColors.red
            //       ),
            //       onPressed: () async {
            //         await submitServiceReportBloc.init(
            //             token,
            //             userCode,
            //             custCode.value,
            //             userTypeCode.value,
            //             mobile.text,
            //             address.text,
            //             modelName.text,
            //             serialNo.text,
            //             natureWork.text,
            //             "",
            //             "",
            //             "",
            //             "",
            //             DateFormat("yyyy-MM-dd").format(
            //                 DateTime.now()),
            //             serviceDateController.text,
            //             designation.text,
            //             email.text,
            //             make.text,
            //             machineType.text,
            //             modelName.text,
            //             others.text,
            //             underWarranty ? "Y" : "N",
            //             underAMC ? "Y" : "N",
            //             amcVisit.text,
            //             visitTypeName.value,
            //             complaint.text,
            //             engineerRemarks.text,
            //             customerRemarks.text,
            //             furtherAction.text,
            //             targetDateController.text,
            //             actionPlan.text,
            //             "",
            //           beforeServiceImage?.path ?? "",
            //           afterServiceImage?.path ?? "",
            //         );
            //       },
            //       child: const Center(child: Text("Submit"))),
            // );
          });
        });
  }

  Widget uploadCard({
    required String title,
    required XFile? image,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.red.shade200,
            width: 1.5,
          ),
        ),
        child: image == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo,
                    color: Colors.red.shade700,
                    size: 55,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Tap to Upload",
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  children: [
                    Image.file(
                      File(image.path),
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: CircleAvatar(
                        backgroundColor: Colors.black54,
                        child: IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.white,
                          ),
                          onPressed: onTap,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Future<void> pickImage({
    required bool isCamera,
    required String type,
  }) async {
    final XFile? image = await _picker.pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 75,
      maxWidth: 1920,
    );

    if (image == null) return;

    // Copy image from cache to app documents
    final appDir = await getApplicationDocumentsDirectory();

    final fileName = "${DateTime.now().millisecondsSinceEpoch}_${image.name}";

    final savedImage = await File(image.path).copy("${appDir.path}/$fileName");

    setState(() {
      switch (type) {
        case "before":
          beforeServiceImage = XFile(savedImage.path);
          break;

        case "after":
          afterServiceImage = XFile(savedImage.path);
          break;

        case "engineer":
          engineerSignature = savedImage;
          break;

        case "customer":
          customerSignature = savedImage;
          break;
        case "serial":
          serialNoImage = XFile(savedImage.path);
          break;
      }
    });
  }

  void showImagePicker(String type) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text("Camera"),
                  onTap: () {
                    Navigator.pop(context);

                    pickImage(
                      isCamera: true,
                      type: type,
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo),
                  title: const Text("Gallery"),
                  onTap: () {
                    Navigator.pop(context);

                    pickImage(
                      isCamera: false,
                      type: type,
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget title(String text, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: Colors.red.shade700,
              size: 24,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget card(Widget child) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.red.shade100,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.red.shade100.withOpacity(.35),
            blurRadius: 18,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: child,
      ),
    );
  }

  Widget field({
    required String label,
    required TextEditingController controller,
    int lines = 1,
    bool readOnly = false,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        maxLines: lines,
        keyboardType: keyboard,
        validator: (v) {
          if (!readOnly && (v == null || v.isEmpty)) {
            return "Required";
          }
          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.red.shade400,
            fontWeight: FontWeight.w500,
          ),
          filled: true,
          fillColor: readOnly
              ? Colors.grey.shade100
              : Colors.red.shade50,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 4,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: Colors.red.shade100,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.red.shade600,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> pickTargetDate() async {
    FocusScope.of(context).unfocus(); // Hide keyboard

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: targetDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        targetDate = picked;
        targetDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<void> pickServiceDate() async {
    FocusScope.of(context).unfocus(); // Hide keyboard

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: serviceDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        serviceDate = picked;
        serviceDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  InkWell _buildVisitTypeDropdown() {
    return InkWell(
      onTap: () {
        _buildVisitTypeListDialog();
      },
      child: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(
            color: AppColors.grey,
          ),
        ),
        child: ValueListenableBuilder<String>(
          valueListenable: visitTypeName,
          builder: (context, value, child) => Text(
            visitTypeName.value,
            style: TextStyle(
                color: (visitTypeName.value == "Select Visit Type")
                    ? AppColors.grey
                    : AppColors.black),
          ),
        ),
      ),
    );
  }

  Future<dynamic> _buildVisitTypeListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select Visit Type",
              style: TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
            ),
            content: _buildVisitTypeDropdownBody(),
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

  BlocConsumer<VisitTypeBloc, ComplainSubtypeState> _buildVisitTypeDropdownBody() {
    return BlocConsumer<VisitTypeBloc, ComplainSubtypeState>(
      bloc: visitTypeBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildVisitTypeLoading,
            content: _buildVisitTypeContent,
            success: _buildVisitTypeContent,
            failed: (form, __) => _buildVisitTypeContent(form));
      },
    );
  }

  Widget _buildVisitTypeLoading(List<ComplainSubtypeModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildVisitTypeContent(List<ComplainSubtypeModel> model) {
    return SizedBox(
      width: ScreenSizeConfig.getFullWidth,
      // height: 160.dw,
      child: ListView.builder(
        itemCount: model.length, // Exclude the first item
        shrinkWrap: true,
        itemBuilder: (context, index) {
          int actualIndex = index; // Adjust index to skip the first item
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  visitTypeName.value = model[actualIndex].meaning;
                  visitTypeCode.value = model[actualIndex].controlCode;
                  Navigator.pop(context);
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(5.0.dw),
                  child: Text(
                    model[actualIndex].meaning,
                    style: TextStyle(fontSize: 15.dw),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(5.0.dw),
                child: Divider(
                  height: 0.8.dh,
                  thickness: 1.dw,
                  color: AppColors.grey,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// machine type dropdown

  InkWell _buildMachineTypeDropdown() {
    return InkWell(
      onTap: () => _buildMachineTypeListDialog(),
      child: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.grey),
        ),
        child: ValueListenableBuilder<String>(
          valueListenable: machineTypeName,
          builder: (_, value, __) {
            return Text(
              value,
              style: TextStyle(
                color: value == "Select Machine Type"
                    ? AppColors.grey
                    : AppColors.black,
              ),
            );
          },
        ),
      ),
    );
  }

  Future<dynamic> _buildMachineTypeListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select Machine Type",
              style: TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
            ),
            content: _buildMachineTypeDropdownBody(),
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

  BlocConsumer<VisitTypeBloc, ComplainSubtypeState> _buildMachineTypeDropdownBody() {
    return BlocConsumer<VisitTypeBloc, ComplainSubtypeState>(
      bloc: machineTypeBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildMachineTypeLoading,
            content: _buildMachineTypeContent,
            success: _buildMachineTypeContent,
            failed: (form, __) => _buildMachineTypeContent(form));
      },
    );
  }

  Widget _buildMachineTypeLoading(List<ComplainSubtypeModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildMachineTypeContent(List<ComplainSubtypeModel> model) {
    return SizedBox(
      width: ScreenSizeConfig.getFullWidth,
      // height: 160.dw,
      child: ListView.builder(
        itemCount: model.length, // Exclude the first item
        shrinkWrap: true,
        itemBuilder: (context, index) {
          int actualIndex = index; // Adjust index to skip the first item
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  machineTypeName.value = model[index].meaning;
                  machineTypeCode.value = model[index].controlCode;
                  machineType.text = model[index].meaning;
                  Navigator.pop(context);
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(5.0.dw),
                  child: Text(
                    model[actualIndex].meaning,
                    style: TextStyle(fontSize: 15.dw),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(5.0.dw),
                child: Divider(
                  height: 0.8.dh,
                  thickness: 1.dw,
                  color: AppColors.grey,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Further Action Dialog

  Widget _buildFurtherActionDropdown() {
    return InkWell(
      onTap: () => _buildFurtherActionListDialog(),
      child: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.grey),
        ),
        child: ValueListenableBuilder<String>(
          valueListenable: furtherActionName,
          builder: (_, value, __) {
            return Text(
              value,
              style: TextStyle(
                color: value == "Select Further Action"
                    ? AppColors.grey
                    : AppColors.black,
              ),
            );
          },
        ),
      ),
    );
  }

  Future<dynamic> _buildFurtherActionListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select Further Action",
              style: TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
            ),
            content: _buildFurtherActionDropdownBody(),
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

  BlocConsumer<VisitTypeBloc, ComplainSubtypeState> _buildFurtherActionDropdownBody() {
    return BlocConsumer<VisitTypeBloc, ComplainSubtypeState>(
      bloc: furtherActionBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildFurtherActionLoading,
            content: _buildFurtherActionContent,
            success: _buildFurtherActionContent,
            failed: (form, __) => _buildFurtherActionContent(form));
      },
    );
  }

  Widget _buildFurtherActionLoading(List<ComplainSubtypeModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildFurtherActionContent(List<ComplainSubtypeModel> model) {
    return SizedBox(
      width: ScreenSizeConfig.getFullWidth,
      // height: 160.dw,
      child: ListView.builder(
        itemCount: model.length, // Exclude the first item
        shrinkWrap: true,
        itemBuilder: (context, index) {
          int actualIndex = index; // Adjust index to skip the first item
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  furtherActionName.value = model[index].meaning;
                  furtherActionCode.value = model[index].controlCode;
                  furtherAction.text = model[index].meaning;
                  Navigator.pop(context);
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(5.0.dw),
                  child: Text(
                    model[actualIndex].meaning,
                    style: TextStyle(fontSize: 15.dw),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(5.0.dw),
                child: Divider(
                  height: 0.8.dh,
                  thickness: 1.dw,
                  color: AppColors.grey,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Build User Type List Dialog

  _buildUserTypeDropdown() {
    return InkWell(
        onTap: () {
          _buildUserTypeListDialog();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.red.shade200,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.red.shade100.withOpacity(.35),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: Colors.red.shade100,
                child: Icon(
                  Icons.person_outline,
                  color: Colors.red.shade700,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ValueListenableBuilder<String>(
                  valueListenable: userTypeName,
                  builder: (_, value, __) {
                    return Text(
                      value,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: value == "Select User Type"
                            ? Colors.grey
                            : Colors.red.shade900,
                      ),
                    );
                  },
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Colors.red.shade700,
                size: 30,
              ),
            ],
          ),
        ));
  }

  _buildUserTypeListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select User Type",
              style: TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
            ),
            content: _buildUserTypeDropdownBody(),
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

  _buildUserTypeDropdownBody() {
    return BlocConsumer<FeedbackUserTypeBloc, FeedbackUserTypeState>(
      bloc: feedbackUserTypeBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildUserTypeLoading,
            content: _buildUserTypeContent,
            success: _buildUserTypeContent,
            failed: (form, __) => _buildUserTypeContent(form));
      },
    );
  }

  Widget _buildUserTypeLoading(List<FeedbackUserTypeModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildUserTypeContent(List<FeedbackUserTypeModel> model) {
    return SizedBox(
      width: ScreenSizeConfig.getFullWidth,
      // height: 160.dw,
      child: ListView.builder(
        itemCount: model.length - 1, // Exclude the first item
        shrinkWrap: true,
        itemBuilder: (context, index) {
          int actualIndex = index + 1; // Adjust index to skip the first item
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  userTypeName.value = model[actualIndex].name;
                  userTypeCode.value = model[actualIndex].code;
                  user.value = "Select User";
                  custCode.value = "";
                  employeeListBloc.init(userTypeCode.value);
                  Navigator.pop(context);
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(5.0.dw),
                  child: Text(
                    model[actualIndex].name,
                    style: TextStyle(fontSize: 15.dw),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(5.0.dw),
                child: Divider(
                  height: 0.8.dh,
                  thickness: 1.dw,
                  color: AppColors.grey,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  _buildEmployeeListBody() {
    return BlocConsumer<EmployeeListBloc, EmployeeListState>(
      bloc: employeeListBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildEmployeeLoading,
            content: _buildEmployeeContent,
            success: _buildEmployeeContent,
            failed: (form, __) => _buildEmployeeContent(form));
      },
    );
  }

  Widget _buildEmployeeLoading(List<EmployeeListModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildEmployeeContent(List<EmployeeListModel> model) {
    return InkWell(
        onTap: () {
          _buildUserListDialog(model);
        },
        child: Container(
          margin: const EdgeInsets.only(top: 18),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.red.shade200,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.red.shade100.withOpacity(.35),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: Colors.red.shade100,
                child: Icon(
                  Icons.business_center,
                  color: Colors.red.shade700,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ValueListenableBuilder<String>(
                  valueListenable: user,
                  builder: (_, value, __) {
                    return Text(
                      value,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: value == "Select User"
                            ? Colors.grey
                            : Colors.red.shade900,
                      ),
                    );
                  },
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down,
                color: Colors.red.shade700,
              )
            ],
          ),
        ));
  }

  Future<void> _buildUserListDialog(List<EmployeeListModel> model) {
    final listNotifier = SearchableEmployeeListNotifier(model);
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(10),
              ),
            ),
            titlePadding:
                EdgeInsets.symmetric(horizontal: 20.dw, vertical: 5.dh),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 20.dw, vertical: 5.dh),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Select or search Customer",
                    style: TextStyle(
                        fontSize: 18.dw,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue),
                  ),
                ),
                SizedBox(
                  height: 10.dh,
                ),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration: InputDecoration(
                    hintText: "search here...",
                    contentPadding: EdgeInsets.all(5.dw),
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
                        borderRadius: BorderRadius.circular(30.dw)),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300),
                        borderRadius: BorderRadius.circular(30.dw)),
                  ),
                )
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                //  height: 200.dw,
                child: ValueListenableBuilder<List<EmployeeListModel>>(
                    valueListenable: listNotifier,
                    builder: (context, list, widget) {
                      return ListView.builder(
                          itemCount: list.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    user.value = userTypeCode.value == "LS"
                                        ? list[index].name
                                        : list[index].firmName;
                                    custCode.value = list[index].custCode;
                                    serviceUserDataBloc.init(custCode.value);
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(
                                      "${userTypeCode.value == 'LS' ? list[index].name : list[index].firmName} - ${list[index].mobileNo}",
                                      style: TextStyle(fontSize: 15.dw),
                                    ),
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
                    })),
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

  BlocConsumer<ServiceUserDataBloc, ProfileState> _buildCustInfoBody() {
    return BlocConsumer<ServiceUserDataBloc, ProfileState>(
      bloc: serviceUserDataBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildCustInfoLoading,
            content: _buildCustInfoContent,
            success: _buildCustInfoContent,
            failed: (form, __) => _buildCustInfoContent(form));
      },
    );
  }

  Widget _buildCustInfoLoading(ProfileModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildCustInfoContent(ProfileModel model) {

    address.text = model.address ?? "";
    contactPerson.text = model.user_name ?? "";
    mobile.text = model.mob_no ?? "";
    email.text = model.email_id ?? "";

    // Don't update designation
    // designation.text = model.designation ?? "";

    // Don't update machine details
    // make.text = ...
    // modelName.text = ...
    // modelNo.text = ...
    // machineType.text = ...
    // serialNo.text = ...
    // others.text = ...

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title("Customer Information", Icons.person),

        field(
          label: "Address",
          controller: address,
          lines: 2,
          readOnly: true,
        ),

        field(
          label: "Contact Person",
          controller: contactPerson,
          readOnly: true,
        ),

        field(
          label: "Designation",
          controller: designation,
          readOnly: false, // Editable
        ),

        field(
          label: "Mobile Number",
          controller: mobile,
          keyboard: TextInputType.phone,
          readOnly: true,
        ),

        field(
          label: "Email",
          controller: email,
          readOnly: false,
        ),
      ],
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
          .where(
            (e) =>
                e.name.toLowerCase().contains(query) ||
                e.mobileNo.toLowerCase().contains(query) ||
                e.firmName.toLowerCase().contains(query),
          )
          .toList();
    }
    notifyListeners();
  }
}
