import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/expo_register_bloc.dart';
import 'package:minda_sales/state/expo_register_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../prefbox.dart';
import '../services/coupon_service.dart';
import '../themes/app_colors.dart';
import '../widgets/drawer_screen.dart';

class ExpoRegisterPage extends StatefulWidget {
  const ExpoRegisterPage({super.key});

  @override
  State<ExpoRegisterPage> createState() => _ExpoRegisterPageState();
}

class _ExpoRegisterPageState extends State<ExpoRegisterPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();

  late ExpoRegisterBloc expoRegisterBloc;

  @override
  void initState() {
    super.initState();
    final couponService = Provider.of<CouponService>(context, listen: false);
    expoRegisterBloc = ExpoRegisterBloc(couponService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("SILCA SPECTRUM 2025"),
      body: Container(
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.grey.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0.dw, vertical: 20.0.dw),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildTitleText("Register for Silca Spectrum 2025🚀"),
                  SizedBox(height: 20.dw),
                  _buildInputCard(Icons.person, "Full Name", nameController),
                  _buildInputCard(Icons.phone, "Phone Number", phoneNumberController),
                  _buildInputCard(Icons.location_city, "City", cityController),
                  _buildInputCard(Icons.map, "State", stateController),
                  _buildInputCard(Icons.email, "Email", emailController),
                  SizedBox(height: 30.dw),
                  buildSubmitButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

 
  Widget _buildTitleText(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 18.dw,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildInputCard(IconData icon, String label, TextEditingController controller) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.dw),
      padding: EdgeInsets.symmetric(horizontal: 15.dw, vertical: 5.dw),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.dw),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(fontSize: 16.dw),
        decoration: InputDecoration(
          icon: Icon(icon, size: 24.dw, color: Colors.redAccent),
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey.shade700, fontSize: 16.dw),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget buildSubmitButton() {
    return BlocConsumer<ExpoRegisterBloc, ExpoRegisterState>(
      bloc: expoRegisterBloc,
      listener: (context, state) {
        state.maybeWhen(
          success: (_, message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message ?? "Registration Successful!")),
            );
            nameController.clear();
            phoneNumberController.clear();
            emailController.clear();
            cityController.clear();
            stateController.clear();
            setState(() {
              prefsBox.delete(kCheckExpo);
              prefsBox.put(kCheckExpo, "N");
            });

            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DrawerScreen(true)));
          },
          failed: (_, message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message ?? "Something went wrong!")),
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        return state.maybeWhen(
          loading: (_) => const Center(child: CircularProgressIndicator()),
          orElse: () => Center(
            child: GestureDetector(
              onTap: () {
                if (_validateInputs()) {
                  expoRegisterBloc.init(phoneNumberController.text,cityController.text, stateController.text, emailController.text );
                }
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 15.dw),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.redAccent, Colors.deepOrangeAccent],
                  ),
                  borderRadius: BorderRadius.circular(12.dw),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.redAccent.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  "Register Now",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18.dw,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  bool _validateInputs() {
    if (nameController.text.isEmpty) {
      _showError("Please enter your name.");
      return false;
    } else if (phoneNumberController.text.isEmpty) {
      _showError("Please enter your phone number.");
      return false;
    } else if (emailController.text.isEmpty) {
      _showError("Please enter your email.");
      return false;
    } else if (cityController.text.isEmpty) {
      _showError("Please enter your city.");
      return false;
    } else if (stateController.text.isEmpty) {
      _showError("Please enter your state.");
      return false;
    }
    return true;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
