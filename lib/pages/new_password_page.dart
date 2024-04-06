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
    // TODO: implement initState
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
        height: MediaQuery.of(context).size.height * 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.orangeShade100,
              AppColors.lightBlue,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildLogoImage(),
            SizedBox(
              height: 50.dh,
            ),
            _buildFormContainer()
          ],
        ),
      ),
    );
  }

  _buildLogoImage() {
    return Image.asset(
      "assets/images/mindaIcon.png",
      alignment: Alignment.topCenter,
      scale: 4,
    );
  }

  _buildFormContainer() {
    return Padding(
      padding: EdgeInsets.all(20.0.dw),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.dw),
        ),
        child: Padding(
          padding: EdgeInsets.all(15.0.dw),
          child: Column(
            children: [
              _buildHeadingText(),
              _buildTextField(
                  Icons.person, "password", false, passwordController),
              SizedBox(
                height: 15.dh,
              ),
              _buildTextField(
                  Icons.key, "confirm password", true, confPasswordController),
              buildSubmitContainer()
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
        "Enter New Password ",
        style: TextStyle(fontSize: 22.dw, fontWeight: FontWeight.bold),
      ),
    );
  }

  _buildTextField(IconData icon, String hintText, bool isPassword,
      TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.0.dh),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: AppColors.black,
            ),
            enabledBorder: _border(),
            focusedBorder: _border(),
            contentPadding: EdgeInsets.all(10.dw),
            hintText: hintText,
            hintStyle: TextStyle(fontSize: 16.dw, color: AppColors.grey)),
      ),
    );
  }

  buildSubmitContainer() {
    return BlocConsumer<NewPasswordBloc, NewPasswordState>(
        bloc: newPasswordBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(message ?? "Something")));
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (BuildContext context) => const LoginPage()),
                    (route) => false);
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return const CircularProgressIndicator();
          }, orElse: () {
            return Container(
              height: 60.dh,
              margin: EdgeInsets.only(top: 10.dh),
              // padding: EdgeInsets.symmetric(horizontal: 20.dw),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.orangeShade200,
                    Colors.red.shade400,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10.dw),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withOpacity(.3),
                    spreadRadius: 1.dw,
                    blurRadius: 5.dw,
                    //  offset: const Offset(1, 2)
                  )
                ],
              ),
              child: ElevatedButton(
                onPressed: () {
                  _changePassword();
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent, elevation: 0),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0.dw),
                  child: Text(
                    "Verify OTP",
                    style: TextStyle(
                        color: AppColors.black,
                        fontSize: 18.dw,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            );
          });
        });
  }

  _changePassword() async {
    await newPasswordBloc.init(
        widget.userId, passwordController.text, confPasswordController.text);
  }

  _border() {
    return OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey, width: 2.dw),
        borderRadius: BorderRadius.circular(35.dw));
  }
}
