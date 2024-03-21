import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../themes/app_colors.dart';

class PopupMediaPage extends StatefulWidget {
  const PopupMediaPage({super.key});

  @override
  State<PopupMediaPage> createState() => _PopupMediaPageState();
}

class _PopupMediaPageState extends State<PopupMediaPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.lightGrey,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(color: AppColors.black,),

        //  centerTitle: true,
          elevation: 0.dw,
       //   toolbarHeight: 80.dw,
          title:Text("Media",style: TextStyle(fontSize: 16.dw,color: AppColors.black),),
          bottom: TabBar(
            unselectedLabelColor: AppColors.red.shade700,
           // indicatorSize: TabBarIndicatorSize.label,
            padding: const EdgeInsets.all(0),
            indicatorPadding: EdgeInsets.zero,
            indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(10.dw),
                color: AppColors.red.shade700,
            ),
           tabs: [
             Tab(
               child: Container(
                 decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(10.dw),
                     border: Border.all(color: AppColors.red.shade700, width: 1.dw)),
                 child: const Align(
                   alignment: Alignment.center,
                   child: Text("Image"),
                 ),
               ),
             ),
             Tab(
               child: Container(
                 decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(10.dw),
                     border: Border.all(color: AppColors.red.shade700, width: 1.dw)),
                 child: const Align(
                   alignment: Alignment.center,
                   child: Text("Video"),
                 ),
               ),
             )
           ],
          ),
        ),
        body:  TabBarView(
          children: [
            Center(
                child: Image.asset("assets/images/silcaman.png")
            ),
            const Center(child: Text("Video"),),
          ],
        ),
      ),
    );
  }
}
