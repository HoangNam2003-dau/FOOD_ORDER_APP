import 'package:flutter/material.dart';
import 'package:Foododerapp/theme/tokens.dart';
import 'favourite_food.dart';
import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {

  final PageController controller = PageController();
  int currentIndex = 0;

  final data = [
    {
      "img": "assets/getstart1.png",
      "title": "Order Food Around You"
    },
    {
      "img": "assets/getstart2.png",
      "title": "Fast Delivery"
    },
    {
      "img": "assets/getstart3.png",
      "title": "Safe Delivery"
    },
  ];

  @override
  void dispose() {
    controller.dispose(); // 🔥 fix leak + gesture bug
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white, // ✅ giữ nền trắng

      body: Column(
        children: [

          // ===== SWIPE =====
          Expanded(
            child: PageView.builder(
              controller: controller,

              // 🔥 THÊM DÒNG NÀY → FIX SWIPE WEB
              physics: const BouncingScrollPhysics(),

              itemCount: data.length,

              onPageChanged: (i) {
                setState(() {
                  currentIndex = i;
                });
              },

              itemBuilder: (context, i) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Image.asset(
                      data[i]["img"]!,
                      height: 220,
                    ),

                    const SizedBox(height: 20),

                    Text(
                      data[i]["title"]!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black, // ✅ nền trắng → chữ đen
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // ===== DOT =====
          Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: List.generate(data.length, (index) {
    return GestureDetector(
      onTap: () {
        controller.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },

      child: Container(
        margin: const EdgeInsets.all(4),
        width: currentIndex == index ? 12 : 8,
        height: currentIndex == index ? 12 : 8,
        decoration: BoxDecoration(
          color: currentIndex == index
              ? orangered200
              : Colors.grey,
          shape: BoxShape.circle,
        ),
      ),
    );
  }),
),

          const SizedBox(height: 20),

          // ===== BUTTON =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orangered200,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FavouriteFoodPage(),
                      ),
                    );
                  },
                  child: const Text("Get Started"),
                ),

                const SizedBox(height: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orangered200,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginPage(),
                      ),
                    );
                  },
                  child: const Text("Login"),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}