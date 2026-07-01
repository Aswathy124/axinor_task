import 'package:flutter/material.dart';
import 'package:bot_toast/bot_toast.dart';
import '../const/app_colors.dart';

class CustomToast {
  static void show(String message, {bool success = true}) {
    BotToast.showCustomText(
      duration: const Duration(seconds: 2),

      toastBuilder: (cancel) {
        return Container(
          margin: const EdgeInsets.only(bottom: 120),

          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),

          decoration: BoxDecoration(
            color: AppColors.white,

            borderRadius: BorderRadius.circular(14),

            border: Border.all(
              color: success ? AppColors.primary : AppColors.textColor,
            ),

            boxShadow: [
              BoxShadow(
                color: AppColors.cardShadow,

                blurRadius: 15,

                spreadRadius: 2,
              ),
            ],
          ),

          child: Row(
            mainAxisSize: MainAxisSize.min,

            children: [
              Icon(
                success ? Icons.check_circle : Icons.error,

                color: success ? AppColors.primary : AppColors.textColor,
              ),

              const SizedBox(width: 10),

              Text(
                message,

                style: const TextStyle(
                  color: AppColors.textColor,

                  fontSize: 14,

                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
