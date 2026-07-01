import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/dasboard/home_screen.dart';
import '../services/auth_services.dart';
import '../widgets/custom_toast.dart';

class LoginController extends GetxController {

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final AuthService service = AuthService();


  var isLoading = false.obs;



  Future<void> login(
      String email,
      String password,
      BuildContext context,
      ) async {


    try {


      isLoading.value = true;



      final response = await service.login(
        email,
        password,
      );



      if(response['access'] != null){



        final prefs = await SharedPreferences.getInstance();


        await prefs.setBool(
          "isLoggedIn",
          true,
        );

        CustomToast.show(
          "Login Successful",
          success: true,
        );



        Future.delayed(
          const Duration(milliseconds: 500),

              (){

            Get.offAll(
                  () => const HomeScreen(),
            );

          },

        );



      }else{
        CustomToast.show(
          "Invalid email or password",
          success: false,
        );


      }



    }catch(e){


      CustomToast.show(
        e.toString(),
        success: false,
      );


    }finally{


      isLoading.value = false;


    }


  }

}
