import 'package:axinor_task/splash_screen.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      builder: BotToastInit(),

      navigatorObservers: [
        BotToastNavigatorObserver(),
      ],

      title: 'My App',
        theme: ThemeData(
          fontFamily: "Inter",
        ),

      home: const SplashScreen(),
    );
  }
}