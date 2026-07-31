import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/send_happy_code_bloc.dart';
import 'package:minda_sales/bloc/service_report_view_bloc.dart';
import 'package:minda_sales/model/service_report_list_model.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../bloc/happy_code_verify_bloc.dart';
import '../state/otp_verify_state.dart';
import '../state/service_report_view_state.dart';
import '../themes/app_colors.dart';

class ServiceReportViewScreen extends StatefulWidget {
  const ServiceReportViewScreen({super.key, required this.id});

  final String id;
  @override
  State<ServiceReportViewScreen> createState() =>
      _ServiceReportViewScreenState();
}

class _ServiceReportViewScreenState extends State<ServiceReportViewScreen> {

  TextEditingController otpController = TextEditingController();
  late ServiceReportService serviceReportService;
  late ServiceReportViewBloc serviceReportViewBloc;
  late SendHappyCodeBloc sendHappyCodeBloc;
  late HappyCodeVerifyBloc happyCodeVerifyBloc;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    serviceReportService = Provider.of<ServiceReportService>(context, listen: false);
    serviceReportViewBloc = ServiceReportViewBloc(serviceReportService);
    serviceReportViewBloc.init(widget.id);
    sendHappyCodeBloc = SendHappyCodeBloc(serviceReportService);
    happyCodeVerifyBloc = HappyCodeVerifyBloc(serviceReportService);
  }
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppTopBar("Service Report View",),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<ServiceReportViewBloc, ServiceReportViewState>(
      bloc: serviceReportViewBloc,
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

  Widget _buildLoading(ServiceReportListModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(ServiceReportListModel report) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [

          /// OTP Verification Status
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: report.happyCodeVery == "Y"
                  ? Colors.green.shade50
                  : Colors.orange.shade50,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Icon(
                  report.happyCodeVery == "Y"
                      ? Icons.verified
                      : Icons.warning_amber_rounded,
                  color: report.happyCodeVery == "Y"
                      ? Colors.green
                      : Colors.orange,
                ),
                const SizedBox(width: 10),
                Text(
                  report.happyCodeVery == "Y"
                      ? "OTP Verified"
                      : "OTP Pending",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: report.happyCodeVery == "Y"
                        ? Colors.green
                        : Colors.orange,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          /// Customer Information
          section(
            "Customer Information",
            Icons.person,
            [
              infoTile("Customer", report.custName ?? ""),
              infoTile("Address", report.address ?? ""),
              infoTile("Mobile", report.mobileNo ?? ""),
              infoTile("Designation", report.designation ?? ""),
              infoTile("Email", report.email ?? ""),
            ],
          ),

          /// Machine Details
          section(
            "Machine Details",
            Icons.precision_manufacturing,
            [
           //   infoTile("Make", report.make),
              infoTile("Model", report.machineModelName),
              // infoTile("Model No", report.mchin_modelno),
              infoTile("Machine Type", report.type_of_mchin),
              infoTile("Serial No", report.machine_slno),
              infoTile("Remarks", report.others),
            ],
          ),

          /// Warranty Details
          section(
            "Warranty Details",
            Icons.verified_user,
            [
              infoTile(
                "Under Warranty",
                report.un_warnty == "Y" ? "Yes" : "No",
              ),
              infoTile(
                "Under AMC",
                report.un_amc == "Y" ? "Yes" : "No",
              ),
              infoTile("AMC Visit No.", report.amc_no ?? ""),
            ],
          ),

          /// Visit Details
          section(
            "Visit Details",
            Icons.engineering,
            [
              infoTile("Visit Type", report.type_visit ?? ""),
              infoTile("Service Date", report.dtOfServ ?? ""),
              infoTile("Status", report.status ?? ""),
            ],
          ),

          /// Complaint
          section(
            "Complaint",
            Icons.report_problem,
            [
              infoTile("Complaint", report.complain_des ?? ""),
            ],
          ),

          /// Nature of Work
          // section(
          //   "Nature Of Work",
          //   Icons.build,
          //   [
          //     infoTile("Nature Of Work", report.nature_of_service ?? ""),
          //   ],
          // ),

          /// Engineer Remarks
          section(
            "Engineer Remarks",
            Icons.person_outline,
            [
              infoTile("Remarks", report.remark_msel ?? ""),
            ],
          ),

          /// Customer Remarks
          section(
            "Customer Remarks",
            Icons.people,
            [
              infoTile("Remarks", report.remark_cust ?? ""),
            ],
          ),

          /// Further Action
          section(
            "Further Action",
            Icons.assignment,
            [
              infoTile("Further Action", report.action_takenby ?? ""),
             // infoTile("Target Date", report.target_dt ?? ""),
              infoTile("Action Plan", report.action_plan ?? ""),
            ],
          ),
          section(
            "Service Images",
            Icons.photo,
            [
              Row(
                children: [

                  Expanded(
                    child: Column(
                      children: [
                        const Text("Before"),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            report.imageone ?? "",
                            height: 150,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                            const Icon(Icons.image_not_supported),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      children: [
                        const Text("After"),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            report.imagetwo ?? "",
                            height: 150,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                            const Icon(Icons.image_not_supported),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [

                /// Download PDF
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      openPdf(report.pdflink);
                    },
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text("Download PDF"),
                  ),
                ),

                if (report.happyCodeVery != "Y") ...[
                  const SizedBox(width: 12),

                  /// Verify OTP
                  Expanded(
                    child: buildSubmitContainer(),
                  ),
                ]
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildSubmitContainer() {
    return BlocConsumer<SendHappyCodeBloc, OtpVerifyState>(
        bloc: sendHappyCodeBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(message ?? "")));
                _showOtpDialog();

              },
              failed: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {

              });
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return Center(child: const CircularProgressIndicator());
          }, orElse: () {
            return ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () async {
                await sendHappyCodeBloc.init(widget.id);

              },
              icon: const Icon(Icons.verified),
              label: const Text("Verify OTP"),
            );
          });
        });
  }

  Widget buildVerifyButton(String otp) {

    return BlocConsumer<HappyCodeVerifyBloc, OtpVerifyState>(
        bloc: happyCodeVerifyBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(message ?? "")));
                Navigator.pop(context);
                serviceReportViewBloc.init(widget.id);
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {

              });
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return const CircularProgressIndicator();
          }, orElse: () {
            return SizedBox(
              width: double.infinity,
              height: 58,
              child:  ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                onPressed: () async {

                  await happyCodeVerifyBloc.init(widget.id, otpController.text);

                },
                child: const Text(
                  "Verify",
                  style: TextStyle(color: Colors.white),
                ),
              )
            );
          });
        });
  }

  Future<void> openPdf(String pdfUrl) async {
    final Uri uri = Uri.parse(pdfUrl);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to open PDF"),
        ),
      );
    }
  }

  void _showOtpDialog() {


    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.lock,
                color: Colors.green,
              ),
              SizedBox(width: 8),
              Text("OTP Verification"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                "Enter the OTP sent to customer's mobile number.",
                style: TextStyle(
                  color: Colors.grey.shade700,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  hintText: "Enter OTP",
                  prefixIcon: const Icon(Icons.password),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

           buildVerifyButton(otpController.text)
          ],
        );
      },
    );
  }

  Widget section(String title, IconData icon, List<Widget> children) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      margin: const EdgeInsets.only(bottom: 18),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.red),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const Divider(height: 25),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget infoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Text(": "),
          Expanded(
            child: Text(
              value.isEmpty ? "-" : value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }



}
