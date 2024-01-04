import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:provider/provider.dart';

import '../bloc/login_bloc.dart';
import '../services/login_service.dart';
import '../state/login_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController userCodeController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController signupUserCodeController = TextEditingController();
  TextEditingController signupPasswordController = TextEditingController();

  bool isSignupScreen = false;
  bool isRememberMe = false;

  late final LoginPageBloc bloc;

  @override
  void initState() {
    super.initState();
    final loginService = Provider.of<LoginService>(context, listen: false);
    bloc = LoginPageBloc(loginService);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: ScreenSizeConfig.getFullWidth,
          height: MediaQuery.of(context).size.height*1,
          decoration: BoxDecoration(gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                AppColors.orangeShade100,
                AppColors.lightBlue,

              ])),
          child: _buildContainer(),
        ),
      ),
    );
  }

  _buildContainer(){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildLogoImage(),
        SizedBox(height: 50.dh,),
       _buildFormContainer()
      ],
    );
  }

  _buildFormContainer(){
    return  AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      padding:  EdgeInsets.all(20.dw),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20.dw),
          boxShadow: [
            BoxShadow(
                color: AppColors.black.withOpacity(0.3),
                blurRadius: 15.dw,
                spreadRadius: 5.dw
            ),
          ]),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    isSignupScreen = false;
                  });
                },
                child: Column(
                  children: [
                    Text(
                      'LOGIN',
                      style: TextStyle(
                          fontSize: 20.dw,
                          fontWeight: FontWeight.bold,
                          color: !isSignupScreen
                              ? AppColors.blue
                              : AppColors.grey),
                    ),
                    if (!isSignupScreen)
                      Container(
                        margin:  EdgeInsets.only(top: 5.dh),
                        height: 3.dh,
                        width: 55.dw,
                        color: AppColors.orange,
                      )
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isSignupScreen = true;
                  });
                },
                child: Column(
                  children: [
                    Text(
                      'SIGNUP',
                      style: GoogleFonts.inter(
                          fontSize: 20.dw,
                          fontWeight: FontWeight.bold,
                          color: isSignupScreen
                              ? AppColors.blue
                              : AppColors.grey),
                    ),
                    if (isSignupScreen)
                      Container(
                        margin:  EdgeInsets.only(top: 5.dh),
                        height: 3.dh,
                        width: 70.dw,
                        color: AppColors.orange,
                      )
                  ],
                ),
              )
            ],
          ),
          if (!isSignupScreen)    buildLogInScreen(),
          if (isSignupScreen) buildSignupSection(),
        ],
      ),
    );
  }

  Widget buildSubmitContainer() {
    return Center(
      child: Container(
        height: 70.dw,
        width: 70.dw,
          margin: EdgeInsets.only(top: 20.dw),
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(60.dw)),
        child: Container(
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [
                          AppColors.orangeShade200,
                          AppColors.red.shade400
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(60.dw),
                    boxShadow: [BoxShadow(
                            color: AppColors.black.withOpacity(.3),
                            spreadRadius: 1.5.dw,
                            blurRadius: 10.dw,
                          //  offset: const Offset(1, 2)
                              )]
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.loginOtpPage);
                  },
                  icon:  Icon(
                    Icons.arrow_forward,
                    color: AppColors.white,
                    size: 35.dw,
                  ),
                ),
              )
      ),
    );
  }

  buildSignupSection() {
    return Container(
      margin:  EdgeInsets.only(top: 25.dh),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildTextField(Icons.person_outline, 'User Name',false, userNameController),
          SizedBox(height: 10.dh,),
          buildTextField(Icons.person, 'User Code', false,signupUserCodeController),
          SizedBox(height: 10.dh,),
          buildTextField(Icons.key_outlined, 'password', true,signupPasswordController),
          buildSubmitContainer()
        ],
      ),
    );
  }

  buildLogInScreen() {
    return Container(
      margin:   EdgeInsets.only(top: 20.dh),
      child: Column(
        children: [
          buildTextField(Icons.person, 'Enter user code', false,userCodeController),
           SizedBox(height: 10.dh,),
          buildTextField(Icons.lock_outline, '********', true,passwordController),
          _buildRememberRow(),
          buildLoginButon()
        ],
      ),
    );
  }

  buildLoginButon() {
    return BlocConsumer<LoginPageBloc, LoginState>(
      bloc: bloc,
      listener: (_, state) {
        state.maybeWhen(
            success: (_,redirectPage) {
              Navigator.pushNamed(context, AppRoutes.loginOtpPage);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Logged in Successfully")));
            },
            failed: (_, message) {
              final message = state.maybeWhen(failed: (_, msg) => msg, orElse: () => null);
              _showSnackBar(message!);
            },
            orElse: () {});
      },
      builder: (context, state) {
        return state.maybeWhen(
          loading: (_) {
            return const CircularProgressIndicator();
          },
          orElse: () {
            return Center(
              child: Container(
                  height: 70.dw,
                  width: 70.dw,
                  margin: EdgeInsets.only(top: 20.dw),
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(60.dw)),
                  child: Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              AppColors.orangeShade200,
                              AppColors.red.shade400
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                        borderRadius: BorderRadius.circular(60.dw),
                        boxShadow: [BoxShadow(
                          color: AppColors.black.withOpacity(.3),
                          spreadRadius: 1.5.dw,
                          blurRadius: 10.dw,
                          //  offset: const Offset(1, 2)
                        )]
                    ),
                    child: IconButton(
                      onPressed: () {
                        bloc.logIn(userCodeController.text, passwordController.text);
                      },
                      icon:  Icon(
                        Icons.arrow_forward,
                        color: AppColors.white,
                        size: 35.dw,
                      ),
                    ),
                  )
              ),
            );
          },
        );
      },
    );
  }

  _buildLogoImage(){
    return  Image.asset(
      "assets/images/mindaIcon.png",
      alignment: Alignment.topCenter,
      scale: 4,
    );
  }

   buildTextField(IconData icon, String hintText, bool isPassword,TextEditingController controller) {
    return Padding(
      padding:  EdgeInsets.only(bottom: 8.0.dh),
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
            contentPadding:  EdgeInsets.all(10.dw),
            hintText: hintText,
            hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey)),
      ),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.grey, width: 2.dw),
        borderRadius: BorderRadius.circular(35.dw));
  }

  _buildRememberRow(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Checkbox(
                value: isRememberMe,
                onChanged: (value) {
                  setState(() {
                    isRememberMe = !isRememberMe;
                  });
                }),
             Text(
              'Remember me',
              style: TextStyle(fontSize: 14.dw, color: AppColors.black),
            )
          ],
        ),
        TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.forgetPasswordPage);
            },
            child:  Text(
              "Forgot Password?",
              style: TextStyle(fontSize: 14.dw, color: AppColors.blue),
            ))
      ],
    );
  }

  _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.black,
        content: Text(message, style: const TextStyle(color: Colors.white))));
  }
}




