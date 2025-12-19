import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:het_app/core/app_theme.dart';
import 'package:het_app/login/login_screen.dart';
import 'package:het_app/setting_screen/setting_screen.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: _initialRoute(),
      getPages: [
        GetPage(name: '/home', page: () => SettingScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
      ],
    );
  }
}

String _initialRoute() {
  // TODO: Replace with session-based routing when authentication is implemented.
  return '/login';
}

