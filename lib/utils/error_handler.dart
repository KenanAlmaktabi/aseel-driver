import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ErrorHandler {
  static void showError(dynamic error, StackTrace? stackTrace) {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }

    String errorMessage = _getErrorMessage(error);

    Get.snackbar(
      'Error'.tr,
      errorMessage,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 4),
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );

    debugPrint('Error: $error');
    debugPrint('StackTrace: $stackTrace');
  }

  static String _getErrorMessage(dynamic error) {
    if (error is String) return error;

    if (error.toString().contains('SocketException') ||
        error.toString().contains('Network is unreachable')) {
      return 'No internet connection. Please check your network settings.'.tr;
    }

    if (error.toString().contains('TimeoutException')) {
      return 'Request timed out. Please try again.'.tr;
    }

    if (error.toString().contains('HttpException')) {
      return 'Server error occurred. Please try again later.'.tr;
    }

    return 'An unexpected error occurred. Please try again.'.tr;
  }

  static Future<void> handleAsyncError(
      AsyncErrorCallback function, {
        bool showLoading = true,
      }) async {
    try {
      if (showLoading) {
        Get.dialog(
          const Center(child: CircularProgressIndicator()),
          barrierDismissible: false,
        );
      }

      await function();

      if (showLoading && (Get.isDialogOpen ?? false)) {
        Get.back();
      }
    } catch (error, stackTrace) {
      if (showLoading && (Get.isDialogOpen ?? false)) {
        Get.back();
      }
      showError(error, stackTrace);
    }
  }
}

typedef AsyncErrorCallback = Future<void> Function();