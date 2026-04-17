import 'package:Foododerapp/theme/tokens.dart';
import 'package:flutter/material.dart';
import 'package:Foododerapp/widgets/frame_component1111.dart';
import 'forgot_password.dart';
import '../services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart'; // 🔥 THÊM

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isHidden = true;

  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,

        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Login",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: orangered200,
                    ),
                  ),
                  const SizedBox(width: 40),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, 'sign_up_page');
                    },
                    child: const Text(
                      "Signup",
                      style: TextStyle(color: Colors.grey, fontSize: 20),
                    ),
                  )
                ],
              ),

              const SizedBox(height: 40),

              // EMAIL
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "E-mail ID / Phone Number",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: emailController,
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        hintText: "Enter your email",
                        hintStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: silver300, width: 1),
                          borderRadius: BorderRadius.circular(br8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: silver300, width: 1),
                          borderRadius: BorderRadius.circular(br8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // PASSWORD
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Password",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: passController,
                      obscureText: isHidden,
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        hintText: "Enter your password",
                        hintStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: silver300, width: 1),
                          borderRadius: BorderRadius.circular(br8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: silver300, width: 1),
                          borderRadius: BorderRadius.circular(br8),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            isHidden
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              isHidden = !isHidden;
                            });
                          },
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                      ),
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const ForgotPasswordPage(),
                            ),
                          );
                        },
                        child: const Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: orangered200,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔥 LOGIN BUTTON (FIX CHÍNH Ở ĐÂY)
              ElevatedButton(
                onPressed: () async {
                  String email = emailController.text.trim();
                  String pass = passController.text.trim();

                  if (email.isEmpty || pass.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Vui lòng nhập đầy đủ")),
                    );
                    return;
                  }

                  if (!email.contains("@")) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Email không hợp lệ")),
                    );
                    return;
                  }

                  bool ok = await AuthService.login(email, pass);

                  if (ok) {

                    // 🔥 LƯU SESSION (QUAN TRỌNG)
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setString("current_user", email);

                    Navigator.pushReplacementNamed(context, 'home_page');

                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Sai tài khoản hoặc mật khẩu")),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: orangered200,
                  minimumSize: const Size(260, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don’t have an account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, 'sign_up_page');
                    },
                    child: const Text(
                      "Sign up",
                      style: TextStyle(
                        color: orangered200,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const FrameComponent1111(
                group110Image: AssetImage('assets/Group-110@2x.png'),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}