import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ErrorMessage extends StatelessWidget {
  String message;

  ErrorMessage({
    super.key,
    required this.message
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline_rounded,color: Colors.brown,size: 50.sp,) ,
          SizedBox(height: 20.h,),
          Text(
            message,
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.brown),
          ),
          SizedBox(height: 80.h,),
        ],
      ),
    );
  }
}
