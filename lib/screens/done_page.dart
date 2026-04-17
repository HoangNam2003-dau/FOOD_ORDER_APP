import 'package:flutter/material.dart';
import 'package:Foododerapp/theme/tokens.dart';
import 'login_page.dart';

class DonePage extends StatelessWidget {
  const DonePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center( // ✅ căn giữa đẹp hơn
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "All set and ready to order!",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Image.asset(
              "assets/meow.png",
              height: 150,
            ),

            const SizedBox(height: 30),

            // 🔥 BUTTON GO
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: orangered200,
                foregroundColor: Colors.white,
                minimumSize: const Size(200, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25), // bo tròn giống hình
                ),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginPage(),
                  ),
                );
              },
              child: const Text(
                "Go!",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}