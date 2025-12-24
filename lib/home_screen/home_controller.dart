import 'package:get/get.dart';

class HomeController extends GetxController {
  final RxInt index = 0.obs;

  void increment() {
    index.value++;
  }
}
