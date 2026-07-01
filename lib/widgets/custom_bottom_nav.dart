import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../const/app_colors.dart';
class CustomBottomNav extends StatefulWidget {
  const CustomBottomNav({super.key});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int selectedIndex = 0;

  final icons = [
    'assets/icons/home.png',
    'assets/icons/user.png',
    'assets/icons/comment.png',
    'assets/icons/fav.png',
  ];

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),

      notchMargin: 8,

      color: AppColors.primary,

      child: SizedBox(
        height: 60,

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          children: [
            navIcon(0),

            navIcon(1),

            const SizedBox(width: 40),

            navIcon(2),

            navIcon(3),
          ],
        ),
      ),
    );
  }

  Widget navIcon(int index) {
    bool selected = selectedIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },

      splashColor: Colors.transparent,

      highlightColor: Colors.transparent,

      child: SizedBox(
        height: 60,

        width: 50,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            ImageIcon(
              AssetImage(icons[index]),

              color: selected ? Colors.white : Colors.white70,

              size: 26,
            ),

            const SizedBox(height: 3),

            // white line/dot under selected icon
            if (selected)
              Container(
                height: 4,

                width: 4,

                decoration: const BoxDecoration(
                  color: Colors.white,

                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
