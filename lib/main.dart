import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:het_app/home_screen/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true).copyWith(
        primaryColor: Colors.red,
        dividerColor: Colors.white,
        colorScheme: ColorScheme.light(primary: Colors.red, outline: Colors.grey[400]),
        chipTheme: const ChipThemeData(showCheckmark: false),
      ),
      initialRoute: _initialRoute(),
      getPages: [GetPage(name: '/home', page: () => HomeScreen())],
    );
  }
}

String _initialRoute() {
  //var session = Get.find<Session>();
  //return session.authenticated.value ? '/main' : '/login';
  return '/home';
}
