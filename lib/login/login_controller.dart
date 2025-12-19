import 'package:get/get.dart';
import 'package:het_app/repository/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:het_app/notification_service/notification_service.dart';

class LoginController extends GetxController {
  final UserRepository _repository = UserRepository();
  final RxBool isLoading = false.obs;

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      final userCredential = await _repository.signInWithGoogle();
      NotificationService.onSuccess('Login successful');
      goToHome();
    } catch (e) {
      NotificationService.onError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithApple() async {
  }

  void goToHome() {
    Get.offAllNamed('/home');
  }
  
}
