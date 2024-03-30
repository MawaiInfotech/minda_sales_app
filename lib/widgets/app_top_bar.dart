import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:flutter/material.dart';
import '../themes/app_colors.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
   AppTopBar(this.text,{key}) : super(key: key);

  String text;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.red,
      automaticallyImplyLeading: true,
      iconTheme:  IconThemeData(color: AppColors.white,size: 23.dw),
    //  centerTitle: true,
      elevation: 1.dw,
      toolbarHeight: 60.dw,
      title: Text(text,style: TextStyle(color: AppColors.white,fontSize: 18.dw),)
    );
  }

  static final _appBar = AppBar();

  @override
  Size get preferredSize => _appBar.preferredSize;
}
