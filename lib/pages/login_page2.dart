import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../layers/layer_one.dart';
import '../layers/layer_three.dart';
import '../layers/layer_two.dart';

class LoginPage2 extends StatelessWidget {
  const LoginPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.orange,
                  AppColors.white
                ]
            )
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
                top: MediaQuery.of(context).size.height * 0.1,
                left: 100.dw,
                child: Image.asset("assets/images/minda.png")),
            Positioned(
                top: MediaQuery.of(context).size.height * 0.3,
                right: 0,
                left: 10.dw,
                bottom: 0,
                child: const LayerOne()),
            Positioned(
                top: MediaQuery.of(context).size.height * 0.33,
                right: 0,
                left: 30.dw,
                bottom: 28.dh,
                child: const LayerTwo()),
            Positioned(
                top: MediaQuery.of(context).size.height * 0.4,
                right: 0,
                bottom: 48.dh,
                child: const LayerThree()),
          ],
        ),
      ),
    );
  }
}