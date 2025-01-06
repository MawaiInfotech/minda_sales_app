import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/expo_register_bloc.dart';
import 'package:minda_sales/pages/homePage.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/services/coupon_service.dart';
import 'package:minda_sales/state/expo_register_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:minda_sales/widgets/drawer_screen.dart';
import 'package:provider/provider.dart';

import '../prefbox.dart';
import '../themes/app_colors.dart';

class ExpoRegisterPage extends StatefulWidget {
  const ExpoRegisterPage({super.key});

  @override
  State<ExpoRegisterPage> createState() => _ExpoRegisterPageState();
}

class _ExpoRegisterPageState extends State<ExpoRegisterPage> {

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  late ExpoRegisterBloc expoRegisterBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final couponService = Provider.of<CouponService>(context, listen: false);
    expoRegisterBloc = ExpoRegisterBloc(couponService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("Register For Auto Expo 2025"),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitleText("Name"),
              _buildTextField(Icons.person, "Enter Name", false, nameController),
              _buildTitleText("Phone Number"),
              _buildTextField(Icons.phone, "Enter Phone Number", false, phoneNumberController),
              _buildTitleText("Email"),
              _buildTextField(Icons.email, "Enter Email", false, emailController),
              buildSubmitContainer()
            ],
          ),
        ),
      ),
    );
  }

  _buildTitleText(String text){
    return Padding(
      padding: EdgeInsets.all(10.0.dw),
      child: Text(text, style: TextStyle(color: AppColors.black, fontSize: 18.dw, fontWeight: FontWeight.bold),),
    );
  }

  _buildTextField(IconData icon, String hintText, bool isPassword,TextEditingController controller) {
    return Container(
      padding:  EdgeInsets.all(10.dw),
      child: TextField(
        style: TextStyle(
            fontSize: 15.dw
        ),
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          prefixIcon: Icon(icon,size: 25.dw,),
          enabledBorder: _border(),
          focusedBorder: _focusBorder(),
          contentPadding:  EdgeInsets.symmetric(horizontal:10.dw),
          hintText: hintText,
          hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey),
        ),
      ),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue.shade100, width: 1.dw),
        borderRadius: BorderRadius.circular(10.dw));
  }

  _focusBorder(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue, width: 1.dw),
        borderRadius: BorderRadius.circular(10.dw));
  }

  Widget buildSubmitContainer() {
    return BlocConsumer<ExpoRegisterBloc, ExpoRegisterState>(
        bloc: expoRegisterBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) async {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message ?? "Something")));
               phoneNumberController.clear();
               nameController.clear();
               emailController.clear();
               setState(() {
                 prefsBox.delete(kCheckExpo);
                 prefsBox.put(kCheckExpo, "N");
               });

                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DrawerScreen(true)));
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {}
          );
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return  const Center(child: CircularProgressIndicator());
          }, orElse: () {
            return Center(
              child: Center(child: ElevatedButton(
                  onPressed: (){
                    if(nameController.text.isNotEmpty) {
                      expoRegisterBloc.init(phoneNumberController.text);
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter your name")));
                    }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.green,),
                  child: const Text("Submit"))),
            );
          });
        });


  }
}
