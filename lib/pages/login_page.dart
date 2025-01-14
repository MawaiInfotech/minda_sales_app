import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:minda_sales/bloc/state_code_bloc.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upgrader/upgrader.dart';
import '../bloc/login_bloc.dart';
import '../model/login_form.dart';
import '../services/login_service.dart';
import '../state/login_state.dart';
import '../widgets/app_textfield.dart';
import '../widgets/drawer_screen.dart';
import 'login_otp_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController userCodeController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController userNameController = TextEditingController();

  bool isSignupScreen = false;
  bool isRememberMe = false;

  late final LoginPageBloc bloc;

  late StateCodeBloc stateCodeBloc;

  @override
  void initState() {
    super.initState();
    final loginService = Provider.of<LoginService>(context, listen: false);
    bloc = LoginPageBloc(loginService);
    bloc.init();
    stateCodeBloc = StateCodeBloc(loginService);
    stateCodeBloc.init();
   //  Geolocator.requestPermission();
    getData();
  }

  bool permissionPopupLogin = false;

  getData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      permissionPopupLogin = prefs.getBool("permissionPopupLogin") ?? false;
      if (!permissionPopupLogin) {
        _showDialog();
      }
    });
    print(permissionPopupLogin);
  }

  _showDialog() async {
    await Future.delayed(const Duration(milliseconds: 50));
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
                "Permission Policy\n We will be needing in this app ?"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Location Permission",
                    style:
                    TextStyle(fontWeight: FontWeight.w600, fontSize: 16.dw),
                  ),
                  const Text(
                    "We want your location so you can keep the track of the plant and site you visited and the work you have done there."
                  ),

                ],
              ),
            ),
            actions: [
              Center(
                child: ElevatedButton(
                    onPressed: () async {
                      SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                      prefs.setBool("permissionPopupLogin", true);
                      Navigator.pop(context);
                      await _requestLocationPermission();
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.green,
                        minimumSize: Size(150.dw, 50.dw)),
                    child: Text(
                      "Continue",
                      style: TextStyle(fontSize: 18.dw),
                    )),
              ),
            ],
          );
        });
  }

  Future<void> _requestLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        // Handle the case where permission is permanently denied or denied
        _showSnackBar("Location permission is required to use this feature.");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      dialogStyle: UpgradeDialogStyle.cupertino,
      showIgnore: false,
      showLater: false,
      child: Scaffold(
        body: BlocConsumer<LoginPageBloc, LoginState>(
          bloc: bloc,
          listener: (_, state) {
            final isSuccess = state.maybeWhen(success: (_) => true, orElse: () => false);
            if (isSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text("Login Successfully"),
                duration: Duration(milliseconds: 500),
              ));
              // print(state.loginModel.userId);
              state.loginModel.userId == "MAWAI01" ? Navigator.push(context, MaterialPageRoute(builder: (context) =>  const DrawerScreen(true)))
              :  Navigator.push(context, MaterialPageRoute(builder: (context) =>   const LoginOtpPage()),);
            }
            final hasFailed = state.maybeWhen(failed: (_, __) => true, orElse: () => false);
            if (hasFailed) {
              final message = state.maybeWhen(failed: (_, msg) => msg, orElse: () => null);
              _showSnackBar(message!);
            }
          },
          builder: (_, state) {
            return state.when(
                loading: _buildLoading,
                content: _buildContent,
                success: _buildContent,
                failed: (form, _) => _buildContent(form));
          },
        ),
      
      ),
    );
  }

  Widget _buildLoading(LoginForm form) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildContent(form),
          Container(
              color: AppColors.white.withOpacity(.3),
              child: const Center(child: CircularProgressIndicator())),
        ],
      ),
    );
  }

  Widget _buildContent(LoginForm form){
    return SingleChildScrollView(
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        height: MediaQuery.of(context).size.height*1,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Red_Ground_2.jpg"),
            fit: BoxFit.cover
          )
        ),
        child: _buildContainer(form),
      ),
    );
  }

  _buildContainer(LoginForm form){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildLogoImage(),
        SizedBox(height: 10.dh,),
        Padding(
          padding: EdgeInsets.all(8.0.dw),
          child: Text("E-MITRA",style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 50.dw,
          ),),
        ),
        //SizedBox(height: 50.dh,),
        _buildFormContainer(form)
      ],
    );
  }

  _buildFormContainer(LoginForm form){
    return  AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      padding:  EdgeInsets.symmetric(horizontal:20.dw,vertical: 10),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                isSignupScreen = false;
              });
            },
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 15.0.dw),
              child: Text(
                'LOGIN',
                style: TextStyle(
                    fontSize: 20.dw,
                    fontWeight: FontWeight.bold,
                    color: !isSignupScreen
                        ? AppColors.blue
                        : AppColors.grey),
              ),
            ),
          ),
          if (!isSignupScreen)    buildLogInScreen(form),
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
                          AppColors.red
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight
                    ),
                    borderRadius: BorderRadius.circular(60.dw),
                    boxShadow: [
                      BoxShadow(
                            color: AppColors.black.withOpacity(.3),
                            spreadRadius: 1.5.dw,
                            blurRadius: 10.dw,
                      ),
                    ]
                ),
                child: IconButton(
                  onPressed: () {
                  //  Navigator.pushNamed(context, AppRoutes.loginOtpPage);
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



  buildLogInScreen(LoginForm form) {
    return Container(
      margin:   EdgeInsets.only(top: 10.dh),
      child: Column(
        children: [
          AppTextField(
            text: form.userId,
            onSearchChanged: bloc.updateEmployeeCode,
            hintText: 'User Code or Mobile No',
            icon: Icons.person,
          ),
          AppTextField(
            text: form.user_pass,
            isPassword: true,
            onSearchChanged: bloc.updatePassword,
            hintText: 'Password',
            icon: Icons.lock,
          ),
          _buildRememberRow(form),
          _buildLoginButton(),
          _buildSignupTextRow()
        ],
      ),
    );
  }

  _buildSignupTextRow(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("New User? "),
        TextButton(onPressed: ()
        {
          Navigator.pushNamed(context, AppRoutes.signUpPage);
        }, child: const Text("Sign Up"))
      ],
    );
  }

  _buildLoginButton() {
    return Center(
      child: Container(
          height: 60.dw,
          width: 60.dw,
          decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(60.dw),
          ),
          child: Container(
            decoration: BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.circular(60.dw),
                boxShadow: [
                  BoxShadow(
                  color: AppColors.black.withOpacity(.3),
                  spreadRadius: 1.5.dw,
                  blurRadius: 10.dw,
                ),
                ]
            ),
            child: IconButton(
              onPressed: () {
                bloc.logIn();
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

  _buildLogoImage(){
    return  Image.asset(
      "assets/images/mindaIcon.png",
      alignment: Alignment.topCenter,
      scale: 4,
    );
  }

   buildTextField(IconData icon, String hintText, bool isPassword,TextEditingController controller) {
    return Container(
      padding:  EdgeInsets.only(bottom: 8.0.dh),
      child: TextField(
        style: TextStyle(
          fontSize: 15.dw
        ),
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
            enabledBorder: _border(),
            focusedBorder: _border(),
            contentPadding:  EdgeInsets.all(10.dw),
            hintText: hintText,
            hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey),
        ),
      ),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.grey, width: 2.dw),
        borderRadius: BorderRadius.circular(35.dw));
  }

  _buildRememberRow(LoginForm form){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Checkbox(
                value: form.shouldRemember,
                onChanged: bloc.updateShouldRemeber
                ),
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
        backgroundColor: AppColors.black,
        content: Text(message, style: const TextStyle(color: AppColors.white))));
  }
}




