import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/state_code_bloc.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:provider/provider.dart';
import '../bloc/login_bloc.dart';
import '../model/login_form.dart';
import '../services/login_service.dart';
import '../state/login_state.dart';
import '../widgets/app_textfield.dart';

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

  late StateCodeBloc stateCodeBloc;

  @override
  void initState() {
    final loginService = Provider.of<LoginService>(context, listen: false);
    bloc = LoginPageBloc(loginService);
    bloc.init();
    stateCodeBloc = StateCodeBloc(loginService);
    stateCodeBloc.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginPageBloc, LoginState>(
        bloc: bloc,
        listener: (_, state) {
          final isSuccess = state.maybeWhen(success: (_) => true, orElse: () => false);
          if (isSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text("Login Successfully"),
              duration: Duration(milliseconds: 500),
            ));
            Navigator.popAndPushNamed(context, AppRoutes.drawerScreen);
          }
          final hasFailed =
          state.maybeWhen(failed: (_, __) => true, orElse: () => false);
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

    );
  }

  Widget _buildLoading(LoginForm form) {
    return Stack(
      children: [
        _buildContent(form),
        Container(
            color: Colors.white.withOpacity(.3),
            child: const Center(child: CircularProgressIndicator())),
      ],
    );
  }

  Widget _buildContent(LoginForm form){
    return SingleChildScrollView(
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        height: MediaQuery.of(context).size.height*1,
        decoration: BoxDecoration(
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
        SizedBox(height: 50.dh,),
       _buildFormContainer(form)
      ],
    );
  }

  _buildFormContainer(LoginForm form){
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
                      style: TextStyle(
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
          if (!isSignupScreen)    buildLogInScreen(form),
          if (isSignupScreen) buildSignupSection(),
        ],
      ),
    );
  }
//Hello00207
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
                    boxShadow: [
                      BoxShadow(
                            color: AppColors.black.withOpacity(.3),
                            spreadRadius: 1.5.dw,
                            blurRadius: 10.dw,
                          //  offset: const Offset(1, 2)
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

  buildSignupSection() {
    return Container(
      margin:  EdgeInsets.only(top: 25.dh),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            children: [
              Expanded(child:  buildTextField(Icons.person_outline, 'User Name',false, userNameController),),
              SizedBox(width: 10.dh,),
              Expanded(child: buildTextField(Icons.person, 'Mobile Number', false,signupUserCodeController),)

            ],
          ),
          SizedBox(height: 10.dw,),
          Row(
            children: [
              Expanded(child:  buildTextField(Icons.person_outline, 'Password',false, userNameController),),
              SizedBox(width: 10.dh,),
              Expanded(child: buildTextField(Icons.person, 'Email', false,signupUserCodeController),)

            ],
          ),
          SizedBox(height: 10.dw,),
          Row(
            children: [
              Expanded(child:  buildTextField(Icons.person_outline, 'City',false, userNameController),),
              SizedBox(width: 10.dh,),
              Expanded(child: buildTextField(Icons.person, 'State', false,signupUserCodeController),)

            ],
          ),
          SizedBox(height: 10.dw,),
          buildTextField(Icons.person, 'Address', false,signupUserCodeController),
          SizedBox(height: 10.dw,),
          buildSubmitContainer()
        ],
      ),
    );
  }

  buildLogInScreen(LoginForm form) {
    return Container(
      margin:   EdgeInsets.only(top: 20.dh),
      child: Column(
        children: [
          AppTextField(
            text: form.userId,
            onSearchChanged: bloc.updateEmployeeCode,
            hintText: 'User Code',
            icon: Icons.person,
          ),
         // buildTextField(Icons.person, 'Enter user code', false,userCodeController),
           SizedBox(height: 10.dh,),
          AppTextField(
            text: form.user_pass,
            isPassword: true,
            onSearchChanged: bloc.updatePassword,
            hintText: 'Password',
            icon: Icons.lock,
          ),
         // buildTextField(Icons.lock_outline, '********', true,passwordController),
          _buildRememberRow(form),
          buildLoginButton(),
          SizedBox(height: 20.dw,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("New User? "),
              TextButton(onPressed: (){
                Navigator.pushNamed(context, AppRoutes.signUpPage);
              }, child: Text("Sign Up"))
            ],
          )
        ],
      ),
    );
  }

  buildLoginButton() {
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
     // height: 60.dh,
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
            hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey)),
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
        backgroundColor: Colors.black,
        content: Text(message, style: const TextStyle(color: Colors.white))));
  }
}




