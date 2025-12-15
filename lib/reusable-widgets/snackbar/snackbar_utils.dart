import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';


class SnackBarUtils {
  static void showSuccess(String title, String message) {
    Get.snackbar(
      title,
      message,
      icon: const Icon(Icons.check_circle, color: Colors.white),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green.shade400,
      borderRadius: 12,
      margin: const EdgeInsets.all(10),
      colorText: Colors.white,
      duration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 500),
      barBlur: 10,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      forwardAnimationCurve: Curves.easeOutBack,
      reverseAnimationCurve: Curves.easeInBack,
    );
  }
  static void showError(String title, String message) {
    Get.snackbar(
      title,
      message,
      icon: const Icon(Icons.error, color: Colors.white),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red.shade400,
      borderRadius: 12,
      margin: const EdgeInsets.all(10),
      colorText: Colors.white,
      duration: const Duration(seconds: 5),
      animationDuration: const Duration(milliseconds: 500),
      barBlur: 10,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      forwardAnimationCurve: Curves.easeOutBack,
      reverseAnimationCurve: Curves.easeInBack,
    );
  }
  static void showInfo(String title, String message, {Color? bgColor}) {
    Get.snackbar(
      title,
      message,
      icon: const Icon(Icons.info, color: Colors.white),
      snackPosition: SnackPosition.TOP,
      backgroundColor: bgColor ?? AppColors.primaryColor,
      borderRadius: 12,
      margin: const EdgeInsets.all(10),
      colorText: Colors.white,
      duration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 500),
      barBlur: 8,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      forwardAnimationCurve: Curves.easeOutBack,
      reverseAnimationCurve: Curves.easeInBack,
    );
  }
}