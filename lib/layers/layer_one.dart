import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

class LayerOne extends StatelessWidget {
  const LayerOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 654.dh,
      decoration:  BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(60.0.dw),
            bottomRight: Radius.circular(60.0.dw)
        ),
      ),
    );
  }
}