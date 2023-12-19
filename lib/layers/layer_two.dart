import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

class LayerTwo extends StatelessWidget {
  const LayerTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 399.dw,
      height: 584.dh,
      decoration:  BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(60.0.dw),
          bottomRight: Radius.circular(60.0.dw),
          bottomLeft: Radius.circular(60.0.dw),
        ),
      ),
    );
  }
}