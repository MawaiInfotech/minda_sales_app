import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class LoginOtpPage extends StatefulWidget {
  const LoginOtpPage({super.key});

  @override
  State<LoginOtpPage> createState() => _LoginOtpPageState();
}

class _LoginOtpPageState extends State<LoginOtpPage> {

  final pinController = TextEditingController();
  final focusNode = FocusNode();
  final formKey = GlobalKey<FormState>();

  Color focusedBorderColor = Color.fromRGBO(23, 171, 144, 1);
  Color fillColor = Color.fromRGBO(243, 246, 249, 0);
  Color borderColor = Color.fromRGBO(23, 171, 144, 0.4);

  final defaultPinTheme = PinTheme(
    width: 56,
    height: 56,
    textStyle: const TextStyle(
      fontSize: 22,
      color: Color.fromRGBO(30, 60, 87, 1),
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(19),
      border: Border.all(color: AppColors.grey),
    ),
  );


  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body:  Container(
        width: ScreenSizeConfig.getFullWidth,
        height: MediaQuery.of(context).size.height*1,
        decoration: BoxDecoration(gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.orangeShade100,
              AppColors.lightBlue,

            ])),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            _buildLogoImage(),
            SizedBox(height:50.dh),
           _buildHeaderText(),
            _buildFormContainer()
          ],
        ),
      ),


    );
  }

  _buildLogoImage(){
    return  Padding(
      padding:  EdgeInsets.only(bottom: 40.0.dh),
      child: Image.asset(
        "assets/images/mindaIcon.png",
        alignment: Alignment.topCenter,
        scale: 4,
      ),
    );
  }

  _buildHeaderText(){
    return  Padding(
      padding:  EdgeInsets.only(bottom: 30.0.dh),
      child: Text("OTP Verification",style: TextStyle(
          fontSize: 22.dw,
          fontWeight: FontWeight.bold
      ),),
    );
  }

  Widget buildSubmitContainer() {
    return Container(
      height: 60.dh,
      margin: EdgeInsets.only(top: 30.dh),
      //  padding: EdgeInsets.symmetric(horizontal: 20.dw),
      decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [
                AppColors.orangeShade200,
                AppColors.red.shade400
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(10.dw),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(.3),
              spreadRadius: 1.dw,
              blurRadius: 5.dw,
              //  offset: const Offset(1, 2)
            )
          ]
      ),
      child:ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.navigationPage);
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            elevation: 0
        ),
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20.0.dw),
          child: Text("Verify",style: TextStyle(
              color: AppColors.black,fontSize: 18.dw,
              fontWeight: FontWeight.bold
          ),),
        ),),
    );
  }

  _buildFormContainer(){
    return  Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Directionality(
            // Specify direction if desired
            textDirection: TextDirection.ltr,
            child: Pinput(
              controller: pinController,
              focusNode: focusNode,
              androidSmsAutofillMethod:
              AndroidSmsAutofillMethod.smsUserConsentApi,
              listenForMultipleSmsOnAndroid: true,
              defaultPinTheme: defaultPinTheme,
              separatorBuilder: (index) => const SizedBox(width: 8),
              validator: (value) {
                return value == '2222' ? null : 'Pin is incorrect';
              },
              // onClipboardFound: (value) {
              //   debugPrint('onClipboardFound: $value');
              //   pinController.setText(value);
              // },
              hapticFeedbackType: HapticFeedbackType.lightImpact,
              onCompleted: (pin) {
                print('onCompleted: $pin');
              },
              onChanged: (value) {
                print('onChanged: $value');
              },
              cursor: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 9),
                    width: 22,
                    height: 1,
                    color: focusedBorderColor,
                  ),
                ],
              ),
              focusedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue),
                ),
              ),
              submittedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  color: fillColor,
                  borderRadius: BorderRadius.circular(19),
                  border: Border.all(color: focusedBorderColor),
                ),
              ),
              errorPinTheme: defaultPinTheme.copyBorderWith(
                border: Border.all(color: Colors.redAccent),
              ),
            ),
          ),
          buildSubmitContainer()
        ],
      ),
    );
  }
}
