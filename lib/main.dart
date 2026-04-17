import 'package:Foododerapp/screens/user_profile.dart';
import 'package:flutter/material.dart';
import 'package:Foododerapp/screens/login_page.dart';
import 'package:Foododerapp/screens/sign_up_page.dart';
import 'package:Foododerapp/screens/home_page.dart';
import 'screens/onboarding_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 🔥 FIX FONT + GIỮ WIDTH 400 NHƯNG KHÔNG CHẶN SWIPE
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);

        return MediaQuery(
          data: mediaQuery.copyWith(textScaleFactor: 1.0),

          child: Align(
            // 🔥 KHÔNG dùng Center nữa
            alignment: Alignment.topCenter,

            child: SizedBox(
              width: 400, // giả lập mobile
              child: child ?? const SizedBox(),
            ),
          ),
        );
      },

      // 🎨 THEME
      theme: ThemeData(
        fontFamily: "Poppins",
        scaffoldBackgroundColor: Colors.white,

        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00C853)),

        textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 14)),
      ),

      // 🚀 ROUTES
      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingPage(),
        '/login': (context) => const LoginPage(),
        'sign_up_page': (context) => const SignUpPage(),
        'home_page': (context) => const HomePage(),
        '/user_profile': (context) => const UserProfile(),
      },
    );
  }
}
