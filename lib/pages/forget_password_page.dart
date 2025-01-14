import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/forget_password_bloc.dart';
import 'package:minda_sales/bloc/otp_verify_bloc.dart';
import 'package:minda_sales/pages/new_password_page.dart';
import 'package:minda_sales/services/forget_password_service.dart';
import 'package:minda_sales/state/forget_password_state.dart';
import 'package:minda_sales/state/otp_verify_state.dart';
import 'package:provider/provider.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  TextEditingController userCodeController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  late ForgetPasswordService forgetPasswordService;
  late ForgetPasswordBloc forgetPasswordBloc;
  late OtpVerifyBloc otpVerifyBloc;

  @override
  void initState() {
    super.initState();
    forgetPasswordService = Provider.of<ForgetPasswordService>(context, listen: false);
    forgetPasswordBloc = ForgetPasswordBloc(forgetPasswordService);
    otpVerifyBloc = OtpVerifyBloc(forgetPasswordService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
    );
  }

  _buildBody() {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Container(
            width: ScreenSizeConfig.getFullWidth,
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/Red_Ground_2.jpg"),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.black.withOpacity(0.3),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildLogoImage(),
                  SizedBox(height: 50.dh),
                  _buildFormContainer(),
                ],
              ),
            ),
          ),
        ),
        _buildBackButton(), // Add the back button here
      ],
    );
  }

  Widget _buildBackButton() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 10,
      left: 10.dw,
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          width: 50.dw,
          height: 50.dw,
          decoration: BoxDecoration(
           color: Colors.black.withOpacity(0.3),

            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Icon(
              Icons.arrow_back,
              color: AppColors.white,
              size: 24.dw,
            ),
          ),
        ),
      ),
    );
  }



  _buildLogoImage() {
    return Image.asset(
      "assets/images/mindaIcon.png",
      alignment: Alignment.topCenter,
      scale: 3.5,
    );
  }

  _buildFormContainer() {
    return Padding(
      padding: EdgeInsets.all(20.0.dw),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.dw),
        ),
        elevation: 8,
        shadowColor: Colors.black26,
        child: Padding(
          padding: EdgeInsets.all(25.0.dw),
          child: Column(
            children: [
              _buildHeadingText(),
              _buildTextField(Icons.person, "User Code or Mobile No.", false, userCodeController),
              SizedBox(height: 20.dh),
              _buildTextField(Icons.lock_outline, "Enter OTP", true, otpController),
              SizedBox(height: 30.dh),
              _buildSubmitContainer(),
            ],
          ),
        ),
      ),
    );
  }

  _buildHeadingText() {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.0.dh),
      child: Text(
        "Forgot Password?",
        style: TextStyle(
          fontSize: 24.dw,
          fontWeight: FontWeight.bold,
          color: AppColors.black,
        ),
      ),
    );
  }

  _buildTextField(IconData icon, String hintText, bool isPassword, TextEditingController controller) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: AppColors.red),
        suffixIcon: isPassword ? null : _buildSendOtpButton(),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: _border(),
        focusedBorder: _border(),
        contentPadding: EdgeInsets.symmetric(vertical: 15.dh, horizontal: 15.dw),
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 16.dw, color: AppColors.grey),
      ),
    );
  }

  _buildSendOtpButton() {
    return BlocConsumer<ForgetPasswordBloc, ForgetPasswordState>(
      bloc: forgetPasswordBloc,
      listener: (_, state) {
        state.maybeWhen(
          success: (_, message) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message ?? "OTP Sent Successfully!")));
          },
          failed: (_, message) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        return state.maybeWhen(
          loading: (_) => const CircularProgressIndicator(),
          orElse: () {
            return TextButton(
              onPressed: _sendOTP,
              child: Text(
                "Send OTP",
                style: TextStyle(fontSize: 14.dw, color: AppColors.blue),
              ),
            );
          },
        );
      },
    );
  }

  _sendOTP() async {
    await forgetPasswordBloc.init(userCodeController.text);
  }

  _buildSubmitContainer() {
    return BlocConsumer<OtpVerifyBloc, OtpVerifyState>(
      bloc: otpVerifyBloc,
      listener: (_, state) {
        state.maybeWhen(
          success: (_, message) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message ?? "OTP Verified Successfully!")));
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NewPasswordPage(userId: userCodeController.text),
              ),
            );
          },
          failed: (_, message) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        return state.maybeWhen(
          loading: (_) => const CircularProgressIndicator(),
          orElse: () {
            return ElevatedButton(
              onPressed: _verifyOTP,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.dw),
                ),
                padding: EdgeInsets.symmetric(horizontal: 25.dw, vertical: 15.dh),
                backgroundColor: AppColors.red,
                shadowColor: Colors.redAccent,
                elevation: 6,
              ),
              child: Text(
                "Verify OTP",
                style: TextStyle(
                  fontSize: 18.dw,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            );
          },
        );
      },
    );
  }

  _verifyOTP() async {
    await otpVerifyBloc.init(userCodeController.text, otpController.text);
  }

  _border() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.grey.withOpacity(0.5), width: 2),
      borderRadius: BorderRadius.circular(15.dw),
    );
  }
}
