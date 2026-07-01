import 'package:axinor_task/const/app_colors.dart';
import 'package:axinor_task/screens/auth/register_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/auth_controller.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/custom_toast.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.put(LoginController());
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(25),

          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const SizedBox(height: 35),

                const Text(
                  "Welcome Back",
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Login",
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 35),

                const Text(
                  "E mail",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor,
                  ),
                ),

                const SizedBox(height: 8),
                CustomTextField(
                  hint: "Enter your E mail",
                  controller: controller.emailController,
                ),

                const SizedBox(height: 15),

                const Text(
                  "Password",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor,
                  ),
                ),

                const SizedBox(height: 8),

                CustomTextField(
                  hint: "Enter your Password",
                  controller: controller.passwordController,
                  obscureText: true,
                  imagePath: "assets/icons/eye.png",
                ),

                Align(
                  alignment: Alignment.centerRight,

                  child: TextButton(
                    onPressed: () {},

                    child: const Text(
                      "Forgot Password ?",
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Obx(() {
                  return CustomButton(

                    text: controller.isLoading.value
                        ? "Loading..."
                        : "Login",


                    onTap: () {


                      String email = controller.emailController.text.trim();

                      String password = controller.passwordController.text.trim();



                      // Email validation

                      if(email.isEmpty){

                        CustomToast.show(
                          "Please enter email",
                          success: false,
                        );

                        return;

                      }



                      if(!GetUtils.isEmail(email)){


                        CustomToast.show(
                          "Enter valid email",
                          success: false,
                        );

                        return;

                      }



                      // Password validation

                      if(password.isEmpty){


                        CustomToast.show(
                          "Please enter password",
                          success: false,
                        );

                        return;

                      }



                      if(password.length < 6){


                        CustomToast.show(
                          "Password must be at least 6 characters",
                          success: false,
                        );

                        return;

                      }



                      // API call

                      controller.login(
                        email,
                        password,context
                      );


                    },


                  );
                }),
                const SizedBox(height: 12),

                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",

                      style: const TextStyle(
                        color: AppColors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),

                      children: [
                        TextSpan(
                          text: "Register",

                          style: const TextStyle(
                            color: Colors.orange,

                            fontWeight: FontWeight.w400,
                          ),

                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Get.to(() => const RegisterScreen());
                            },
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: const [
                    Expanded(child: Divider()),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),

                      child: Text(
                        "Or Login With",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textColor,
                        ),
                      ),
                    ),

                    Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Container(
                      height: 38,
                      width: 45,

                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.green50),
                        borderRadius: BorderRadius.circular(5),
                      ),

                      child: Center(
                        child: Image.asset(
                          'assets/icons/google.png',
                          height: 25,
                          width: 30,
                        ),
                      ),
                    ),

                    const SizedBox(width: 30),

                    Container(
                      height: 38,
                      width: 45,

                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.green50),
                        borderRadius: BorderRadius.circular(5),
                      ),

                      child: Center(
                        child: Image.asset(
                          'assets/icons/apple.png',
                          height: 25,
                          width: 30,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
