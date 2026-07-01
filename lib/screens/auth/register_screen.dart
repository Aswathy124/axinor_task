import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import '../../const/app_colors.dart';
import '../../controller/register_controller.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RegisterController controller = Get.put(RegisterController());

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(23),

          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Align(
                  alignment: Alignment.topRight,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: const Text(
                      "Skip",

                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  "Welcome",

                  style: TextStyle(
                    color: AppColors.primary,

                    fontSize: 22,

                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Register",

                  style: TextStyle(
                    color: AppColors.textColor,

                    fontSize: 22,

                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 38),

                fieldTitle("E mail"),

                CustomTextField(
                  hint: "Enter your E mail",
                  controller: controller.emailController,
                ),

                SizedBox(height: 14),

                fieldTitle("Phone Number"),

                CustomTextField(
                  controller: controller.phoneController,
                  hint: "Enter your Mobile Number",
                ),

                const SizedBox(height: 14),

                fieldTitle("Password"),

                CustomTextField(
                  controller: controller.passwordController,
                  hint: "Enter your Password",

                  obscureText: true,

                  imagePath: "assets/icons/eye.png",
                ),

                const SizedBox(height: 14),

                fieldTitle("Confirm Password"),

                CustomTextField(
                  hint: "Re enter your Password",
                  controller: controller.confirmPasswordController,
                  obscureText: true,

                  imagePath: "assets/icons/eye.png",
                ),

                const SizedBox(height: 15),

                Obx(() {
                  return CustomButton(
                    text: controller.isLoading.value
                        ? "Loading..."
                        : "Register",

                    onTap: () {
                      controller.register();
                    },
                  );
                }),

                const SizedBox(height: 15),

                Center(
                  child: RichText(
                    text: const TextSpan(
                      text: "Already have an account? ",

                      style: TextStyle(color: AppColors.greyText, fontSize: 13),

                      children: [
                        TextSpan(
                          text: "Log In",

                          style: TextStyle(color: Colors.orange),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                Row(
                  children: [
                    const Expanded(child: Divider()),

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),

                      child: Text(
                        "Or Continue With",

                        style: TextStyle(
                          color: AppColors.textColor,

                          fontSize: 14,
                        ),
                      ),
                    ),

                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    socialIcon("assets/icons/google.png"),

                    const SizedBox(width: 30),

                    socialIcon("assets/icons/apple.png"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget fieldTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),

      child: Text(
        text,

        style: const TextStyle(
          fontSize: 16,

          fontWeight: FontWeight.w500,

          color: AppColors.textColor,
        ),
      ),
    );
  }

  Widget socialIcon(String image) {
    return Container(
      height: 38,

      width: 45,

      decoration: BoxDecoration(
        border: Border.all(color: AppColors.green50),

        borderRadius: BorderRadius.circular(5),
      ),

      child: Center(child: Image.asset(image, height: 25, width: 30)),
    );
  }
}
