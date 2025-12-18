import 'package:get/get.dart';
import 'package:het_app/home_screen/home_screen.dart';
import 'package:het_app/repository/user_repository.dart';
import 'package:flutter/material.dart';

class LoginController extends GetxController {
  final UserRepository _repository = UserRepository();
  final RxBool isLoading = false.obs;

  Future<void> signInWithGoogle() async {
    try{
      isLoading.value= true;
      final userCredential = await UserRepository().signInWithGoogle();
      if(userCredential != null) {
        _showSuccessSnackbar(userCredential.user);
        goToHome();
      }
    }
    catch(e) {
      _showErrorSnackbar(e.toString());
    }
    finally {
      isLoading.value= false;
    }
  }

  Future<void> signInWithApple() async {
  }

  void goToHome() {
    Get.offAllNamed('/home');
  }
  void _showSuccessSnackbar(user ) {
    Get.snackbar(
      'Success',
      'Login successful',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
  void _showErrorSnackbar(String message){
    Get.snackbar(
      'Error',
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

}
