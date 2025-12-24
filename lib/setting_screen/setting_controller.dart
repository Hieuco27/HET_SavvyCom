import 'package:get/get.dart';
import 'package:het_app/repository/user_repository.dart';
import 'package:het_app/notification_service/notification_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SettingController extends GetxController {
  final UserRepository _repository = UserRepository();
  final RxBool isLoading = false.obs;
  //Observable for user data
  final Rx<User?> currentUser = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
    _repository.authStateChanges.listen((User? user) async {
      if (user != null) {
        await user.reload();
       
      }
      currentUser.value = _repository.currentUser;
    });
  }

  Future<void> _loadUserData() async {
    final user = _repository.currentUser;
    if (user != null) {
      await user.reload();
    }
    currentUser.value = _repository.currentUser;
  }

  String? get displayName => currentUser.value?.displayName;
  String? get email => currentUser.value?.email;
  String? get photoUrl => currentUser.value?.photoURL;

  Future<void> signOut() async {
    try {
      isLoading.value = true;
      final result = await _repository.signOut();
      if (result.isSuccess) {
        NotificationService.onSuccess('Sign out successful');
        Get.offAllNamed('/login');
      } else {
        NotificationService.onError(result.message ?? 'Sign out failed');
      }
    } catch (e) {
      NotificationService.onError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      final result = await _repository.signInWithGoogle();
      if (result.isSuccess && result.data != null) {
        await result.data!.user?.reload();
      currentUser.value = result.data!.user;
        NotificationService.onSuccess('Login successful');
      }
      else {
        NotificationService.onError(result.message ?? 'Sign in with Google failed');
      }
    } catch (e) {
      NotificationService.onError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
   Future<void> signInWithApple() async {
    NotificationService.onError('Apple sign in not supported on this platform');
   }

}
