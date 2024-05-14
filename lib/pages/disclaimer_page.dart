import 'package:flutter/material.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class DisclaimerPage extends StatefulWidget {
  const DisclaimerPage({super.key});

  @override
  State<DisclaimerPage> createState() => _DisclaimerPageState();
}

class _DisclaimerPageState extends State<DisclaimerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  const AppTopBar("Disclaimer"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildImage(),
          SizedBox(height: 20.dw),
          _buildDisclaimerColumn()
        ],
      ),
    );
  }


  _buildImage() {
    return Container(
      padding: EdgeInsets.only(top: 10.dh),
      width: double.infinity,
      height: 140.dh,
      child: Center(
          child: Image.asset(
        "assets/images/warning.png",
        scale: 2,
      )),
    );
  }

  _buildDisclaimerColumn() {
    return Padding(
      padding: EdgeInsets.all(10.0.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "Disclaimer",
            style: TextStyle(fontSize: 20.dw),
          ),
          const Divider(),
          _buildDiscPointRow(Icons.rectangle,
              "In compliance with current regulations relating to industrial property, we hereby state that the trade-mark or trade names mentioned in our catalogue are the exclusive property of authorized manufacturer of Locks/OEM/ Users. Said trade-marks or trade names are nominated only for the purpose of information so that any lock for which our keys are made can be rapidly identified. This catalogue is reserved exclusively for professional key cutters who use Minda Silca products. All information and illustration in this catalogue are for guidance only. Minda Silca reserves the right to alter designs, dimensions or prices without prior notice. The content of this catalogue are fully protected by copyright and may not be copied or reproduced in any form, without written permission from Minda Silca. Any infringement will be dealt with under Indian law."),
        ],
      ),
    );
  }

  _buildDiscPointRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 10.dw,
          color: AppColors.red,
        ),
        SizedBox(
          width: 10.dw,
        ),
        Flexible(
            child: Text(
          text,
          style: TextStyle(fontSize: 14.dw),
        )),
      ],
    );
  }
}
