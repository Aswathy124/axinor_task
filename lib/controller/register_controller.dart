import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../screens/dasboard/home_screen.dart';

class RegisterController extends GetxController {
  final emailController = TextEditingController();

  final phoneController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  var isLoading = false.obs;

  void register() {
    if (emailController.text.isEmpty ||
        phoneController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");

      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar("Error", "Password not matching");

      return;
    }

    isLoading.value = true;

    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;

      Get.snackbar("Success", "Registration completed");

      Get.offAll(() => const HomeScreen());
    });
  }

  @override
  void onClose() {
    emailController.dispose();

    phoneController.dispose();

    passwordController.dispose();

    confirmPasswordController.dispose();

    super.onClose();
  }
}
