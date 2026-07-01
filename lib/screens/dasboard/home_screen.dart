import 'package:axinor_task/const/app_colors.dart';
import 'package:flutter/material.dart';

import '../../widgets/custom_bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> foodList = [
    {
      "image": "assets/images/cheese_burger.png",
      "title": "Cheeseburger",
      "subtitle": "Wendy's Burger",
      "rating": "4.9",
    },

    {
      "image": "assets/images/hamburger.png",
      "title": "Hamburger",
      "subtitle": "Veggie Burger",
      "rating": "4.8",
    },

    {
      "image": "assets/images/ham_2.png",
      "title": "Hamburger",
      "subtitle": "Chicken Burger",
      "rating": "4.6",
    },

    {
      "image": "assets/images/ham_3.png",
      "title": "Hamburger",
      "subtitle": "Fried Chicken Burger",
      "rating": "4.5",
    },
  ];

  List<Map<String, dynamic>> filteredFood = [];

  @override
  void initState() {
    super.initState();

    filteredFood = List.from(foodList);
  }

  void searchFood(String value) {
    setState(() {
      if (value.isEmpty) {
        filteredFood = List.from(foodList);
      } else {
        filteredFood = foodList.where((food) {
          final title = food["title"].toString().toLowerCase();

          final subtitle = food["subtitle"].toString().toLowerCase();

          return title.contains(value.toLowerCase()) ||
              subtitle.contains(value.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        "Foodgo",

                        style: TextStyle(
                          color: AppColors.brownText,

                          fontFamily: "Lobster",

                          fontSize: 34,
                        ),
                      ),

                      Text(
                        "Order your favourite food!",

                        style: TextStyle(
                          color: AppColors.greyText,

                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  Container(
                    height: 50,

                    width: 50,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),

                      image: const DecorationImage(
                        image: AssetImage("assets/images/profile.png"),

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 55,

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(18),

                        boxShadow: [
                          BoxShadow(
                            blurRadius: 15,

                            color: Colors.grey.shade300,
                          ),
                        ],
                      ),

                      child: TextField(
                        controller: searchController,

                        onChanged: searchFood,

                        decoration: const InputDecoration(
                          hintText: "Search",

                          prefixIcon: Padding(
                            padding: EdgeInsets.all(15),

                            child: ImageIcon(
                              AssetImage('assets/icons/search.png'),

                              size: 16,
                            ),
                          ),

                          border: InputBorder.none,

                          contentPadding: EdgeInsets.only(top: 16),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Container(
                    height: 55,

                    width: 55,

                    decoration: BoxDecoration(
                      color: AppColors.primary,

                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: const Padding(
                      padding: EdgeInsets.all(16),

                      child: ImageIcon(AssetImage('assets/icons/filter.png')),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: 45,

                child: ListView(
                  scrollDirection: Axis.horizontal,

                  children: [
                    category("All", true),

                    category("Combos"),

                    category("Sliders"),

                    category("Classic"),
                  ],
                ),
              ),

              const SizedBox(height: 29),

              Expanded(
                child: filteredFood.isEmpty
                    ? const Center(child: Text("No food found"))
                    : GridView.builder(
                        itemCount: filteredFood.length,

                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,

                              crossAxisSpacing: 18,

                              mainAxisSpacing: 18,

                              childAspectRatio: 0.78,
                            ),

                        itemBuilder: (context, index) {
                          final food = filteredFood[index];

                          return foodCard(
                            image: food["image"],

                            title: food["title"],

                            subtitle: food["subtitle"],

                            rating: food["rating"],
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: Container(
        height: 60,

        width: 60,

        decoration: const BoxDecoration(
          shape: BoxShape.circle,

          color: AppColors.primary,
        ),

        child: const Icon(Icons.add, color: Colors.white),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: const CustomBottomNav(),
    );
  }

  Widget category(String text, [bool selected = false]) {
    return Container(
      margin: const EdgeInsets.only(right: 12),

      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),

      decoration: BoxDecoration(
        color: selected ? AppColors.primary : Colors.white,

        borderRadius: BorderRadius.circular(15),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: selected ? AppColors.textColor : AppColors.greyText,

          fontSize: 16,
        ),
      ),
    );
  }

  Widget foodCard({
    required String image,

    required String title,

    required String subtitle,

    required String rating,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.09),

            blurRadius: 17,

            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),

              child: Image.asset(image, fit: BoxFit.contain),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),

            child: Text(
              title,

              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16,color: AppColors.brownText),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),

            child: Text(
              subtitle,

              style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 15,color: AppColors.brownText),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),

            child: Row(
              children: [
                const Icon(Icons.star, color: Color(0xFFFF9633), size: 18),

                const SizedBox(width: 4),

                Text(rating),

                const Spacer(),

                const ImageIcon(AssetImage('assets/icons/fav.png'))
              ],
            ),
          ),
        ],
      ),
    );
  }
}
