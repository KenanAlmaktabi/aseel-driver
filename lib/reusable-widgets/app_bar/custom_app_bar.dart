import 'package:aseel_driver/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool needLeading ;

  const CustomAppBar({super.key, required this.title , this.needLeading = false});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title , style: TextStyle(color: AppColors.backgroundColor),),
      backgroundColor: AppColors.primaryColor,
      centerTitle: true,
      leading:needLeading? IconButton(
          onPressed: (){
        Get.back();
      },
          icon: Icon(Icons.arrow_back , color: AppColors.backgroundColor,)):
      SizedBox.shrink(),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}