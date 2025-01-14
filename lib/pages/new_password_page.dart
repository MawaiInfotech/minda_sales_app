import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/new_password_bloc.dart';
import 'package:minda_sales/pages/login_page.dart';
import 'package:minda_sales/services/forget_password_service.dart';
import 'package:minda_sales/state/new_password_state.dart';
import 'package:provider/provider.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class NewPasswordPage extends StatefulWidget {
  const NewPasswordPage({super.key, required this.userId});

  final String userId;

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confPasswordController = TextEditingController();

  late ForgetPasswordService forgetPasswordService;
  late NewPasswordBloc newPasswordBloc;

  @override
  void initState() {
    super.initState();
    forgetPasswordService =
        Provider.of<ForgetPasswordService>(context, listen: false);
    newPasswordBloc = NewPasswordBloc(forgetPasswordService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
    );
  }

  _buildBody() {
    return SingleChildScrollView(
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
      padding: EdgeInsets.symmetric(horizontal: 20.0.dw),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.dw),
        ),
        elevation: 8,
        child: Padding(
          padding: EdgeInsets.all(25.0.dw),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeadingText(),
              _buildTextField(Icons.lock_outline, "New Password", true, passwordController),
              SizedBox(height: 20.dh),
              _buildTextField(Icons.lock_reset_outlined, "Confirm New Password", true, confPasswordController),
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
        "Reset Your Password",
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
        filled: true,
        fillColor: AppColors.white,
        enabledBorder: _border(),
        focusedBorder: _border(),
        contentPadding: EdgeInsets.symmetric(vertical: 15.dh, horizontal: 15.dw),
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 16.dw, color: AppColors.grey),
      ),
    );
  }

  _buildSubmitContainer() {
    return BlocConsumer<NewPasswordBloc, NewPasswordState>(
      bloc: newPasswordBloc,
      listener: (_, state) {
        state.maybeWhen(
          success: (_, message) {
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message ?? "Password updated successfully!")));
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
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
          loading: (_) => const Center(child: CircularProgressIndicator()),
          orElse: () {
            return Align(
              alignment: Alignment.center,
              child: ElevatedButton(
                onPressed: _changePassword,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.dw),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 25.dw, vertical: 15.dh),
                  backgroundColor: AppColors.red,
                  shadowColor: AppColors.red.withOpacity(0.5),
                  elevation: 6,
                ),
                child: Text(
                  "Update Password",
                  style: TextStyle(
                    fontSize: 18.dw,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  _changePassword() async {
    await newPasswordBloc.init(
        widget.userId, passwordController.text, confPasswordController.text);
  }

  _border() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.grey.withOpacity(0.5), width: 2),
      borderRadius: BorderRadius.circular(15.dw),
    );
  }
}
