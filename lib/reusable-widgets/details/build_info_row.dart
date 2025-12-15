import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_colors.dart';

class BuildInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final ThemeData? theme;
  final IconData? icon;



  const BuildInfoRow({super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.theme,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon,size: 20.sp,color: AppColors.secondaryColor,),
          SizedBox(width: 2.w,),
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.secondaryColor
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child:
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
