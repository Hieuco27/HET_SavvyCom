import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:het_app/home_screen/home_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: Obx(() {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Home ${controller.index.value}", style: const TextStyle(color: Color(0xFF737373), fontSize: 12)),
              CupertinoButton(child: const Text("Increment"), onPressed: () => controller.increment()),
            ],
          ),
        );
      }),
    );
  }
}
