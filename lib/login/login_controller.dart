import 'package:get/get.dart';
import 'package:het_app/repository/user_repository.dart';
import 'package:het_app/notification_service/notification_service.dart';

class LoginController extends GetxController {
  final UserRepository _repository = UserRepository();
  final RxBool isLoading = false.obs;
  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      final result = await _repository.signInWithGoogle();
      if(result.isSuccess && result.data != null) {
        // Ensure latest profile (displayName/photoURL) is available
        await result.data!.user?.reload();
        NotificationService.onSuccess('Login successful');
        goToHome();
      } else {
        NotificationService.onError(result.message ?? 'Login failed');
      }
    } catch (e) {
      NotificationService.onError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> signInWithApple() async {
  }
  void goToHome() {
    Get.offAllNamed('/setting');
  } 
}
