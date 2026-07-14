import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/happy_code_verify_bloc.dart';
import 'package:minda_sales/pages/service_report_list_screen.dart';
import 'package:provider/provider.dart';

import '../services/service_report_service.dart';
import '../state/otp_verify_state.dart';
import '../widgets/drawer_screen.dart';

class ServiceOtpVerifyScreen extends StatefulWidget {
  final String mobileNumber;
  final String reportId;

  const ServiceOtpVerifyScreen({
    super.key,
    required this.mobileNumber,
    required this.reportId,
  });

  @override
  State<ServiceOtpVerifyScreen> createState() => _ServiceOtpVerifyScreenState();
}

class _ServiceOtpVerifyScreenState extends State<ServiceOtpVerifyScreen> {
  final List<TextEditingController> controllers =
  List.generate(6, (_) => TextEditingController());

  final List<FocusNode> focusNodes =
  List.generate(6, (_) => FocusNode());

  bool loading = false;

  int seconds = 60;

  Timer? timer;

  late ServiceReportService serviceReportService;
  late HappyCodeVerifyBloc happyCodeVerifyBloc;


  @override
  void initState() {
    super.initState();
    serviceReportService = Provider.of<ServiceReportService>(context, listen: false);
    happyCodeVerifyBloc = HappyCodeVerifyBloc(serviceReportService);
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();

    for (var e in controllers) {
      e.dispose();
    }

    for (var e in focusNodes) {
      e.dispose();
    }

    super.dispose();
  }

  void startTimer() {
    seconds = 60;

    timer?.cancel();

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (t) {
        if (seconds == 0) {
          t.cancel();
        } else {
          setState(() {
            seconds--;
          });
        }
      },
    );
  }

  String get otp =>
      controllers.map((e) => e.text).join();

  Future<void> verifyOtp() async {
    if (otp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter 6 digit OTP"),
        ),
      );

    }
    await happyCodeVerifyBloc.init(widget.reportId, otp);
  }

  Widget otpBox(int index) {
    return SizedBox(
      width: 48,
      child: TextField(
        controller: controllers[index],
        focusNode: focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: Colors.red.shade50,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
              color: Colors.red.shade200,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
              color: Colors.red.shade700,
              width: 2,
            ),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 5) {
            focusNodes[index + 1].requestFocus();
          }

          if (value.isEmpty && index > 0) {
            focusNodes[index - 1].requestFocus();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: SafeArea(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 40,
                bottom: 40,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xffB71C1C),
                    Color(0xffD32F2F),
                    Color(0xffF44336),                  ],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(35),
                ),
              ),
              child: const Column(
                children: [

                  CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.verified_user,
                      color: Color(0xffC62828),
                      size: 45,
                    ),
                  ),

                  SizedBox(height: 18),

                  Text(
                    "OTP Verification",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  children: [

                    const SizedBox(height: 20),

                    const Text(
                      "To complete the submission of your service report, please verify the OTP sent to customer registered mobile number.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 10,
                            color: Colors.grey.shade300,
                          )
                        ],
                      ),
                      child: Column(
                        children: [

                          const Icon(
                            Icons.sms,
                            color: Color(0xffC62828),
                            size: 45,
                          ),

                          const SizedBox(height: 15),

                          const Text(
                            "OTP has been sent to",
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            widget.mobileNumber,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),

                          const SizedBox(height: 10),


                        ],
                      ),
                    ),

                    const SizedBox(height: 35),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        6,
                            (index) => otpBox(index),
                      ),
                    ),

                    const SizedBox(height: 30),

                    seconds == 0
                        ? TextButton(
                      onPressed: () {
                        startTimer();

                        /// Call Resend OTP API
                      },
                      child: const Text(
                        "Resend OTP",
                        style: TextStyle(fontSize: 17),
                      ),
                    )
                        : Text(
                      "Resend OTP in 00:${seconds.toString().padLeft(2, '0')}",
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const Spacer(),

                    SafeArea(child: buildSubmitContainer())
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }


  Widget buildSubmitContainer() {
    print(otp);
    return BlocConsumer<HappyCodeVerifyBloc, OtpVerifyState>(
        bloc: happyCodeVerifyBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(message ?? "Happy Code Verified Successfully")));
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DrawerScreen(false),
                  ),
                      (route) => false,
                );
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
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffC62828),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                ),
                onPressed: verifyOtp,
                child: Text(
                  "VERIFY OTP",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            );
          });
        });
  }
}