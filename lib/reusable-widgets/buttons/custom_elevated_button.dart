import 'package:aseel_driver/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final ThemeData? theme ;
  final IconData? icon;
  final double? fontSize ;
  final double buttonWidth ;

  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.theme,
    this.icon,
    this.fontSize = 16,
    required this.buttonWidth
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: theme != null ? theme!.primaryColor :AppColors.primaryColor,
        fixedSize: Size(buttonWidth, 20.h),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      ),
      onPressed: onPressed,
      child: isLoading
          ? SizedBox(
        width: 20.w,
        height: 20.h,
        child: CircularProgressIndicator(color: Colors.white),
      )
          : Row(
            children: [
              Icon(icon,color: AppColors.backColor,),
              Text(text, textDirection: TextDirection.rtl,style: TextStyle(fontSize: fontSize?.sp ,color: Colors.white)),
            ],
          ),
    );
  }
}