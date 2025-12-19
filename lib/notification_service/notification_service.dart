import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:het_app/core/app_colors.dart';

class NotificationService {
 static void onSuccess(String message) {
    Get.snackbar(
      'Success',
      message,
      backgroundColor: AppColors.successColor,
      colorText: Colors.white,
    );
  }
  static void onError(String message) {
    Get.snackbar(
      'Error',
      message,
      backgroundColor: AppColors.errorColor,
      colorText: Colors.white,
    );
  }
 static void onWarning(String message) {
    Get.snackbar(
      'Warning',
      message,
      backgroundColor: AppColors.warningColor,
      colorText: Colors.white,
    );
  }
  static void onInfo(String message) {
    Get.snackbar(
      'Info',
      message,
      backgroundColor: AppColors.infoColor,
      colorText: Colors.white,
    );
  }
  
}