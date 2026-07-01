import 'package:flutter/material.dart';
import '../const/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const CustomButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: double.infinity,

        height: 45,

        decoration: BoxDecoration(
          color: AppColors.primary,

          borderRadius: BorderRadius.circular(8),
        ),

        child: Center(
          child: Text(
            text,

            style: const TextStyle(
              fontSize: 16,

              fontWeight: FontWeight.w500,

              color: AppColors.textColor,
            ),
          ),
        ),
      ),
    );
  }
}
