import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:flutter/material.dart';
import '../themes/app_colors.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.lightGrey,
      automaticallyImplyLeading: true,
      iconTheme: const IconThemeData(color: AppColors.black),
      centerTitle: true,
      elevation: 0.dw,
      toolbarHeight: 80.dw,
      title: Image.asset(
        "assets/images/mindaIcon.png",
        scale: 6.dw,
      ),
      // actions: [
      //   IconButton(onPressed: (){}, icon: Icon(Icons.location_on,size: 25.dw,))
      // ],
    );
  }

  static final _appBar = AppBar();

  @override
  Size get preferredSize => _appBar.preferredSize;
}
