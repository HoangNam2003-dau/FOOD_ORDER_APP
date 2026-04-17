import 'package:Foododerapp/theme/tokens.dart';
import 'package:flutter/material.dart';
import 'package:Foododerapp/widgets/frame_component1111.dart';
import '../services/auth_service.dart'; // 🔥 THÊM

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool isHidden = true;

  // 🔥 THÊM CONTROLLER
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmController = TextEditingController();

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
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(color: Colors.grey, fontSize: 20),
                    ),
                  ),
                  const SizedBox(width: 40),
                  const Text(
                    "Signup",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: orangered200,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // 🔥 USERNAME
              buildInput("Username", "Enter your username", usernameController),

              const SizedBox(height: 20),

              // 🔥 EMAIL
              buildInput("E-mail ID / Phone Number", "Enter your email", emailController),

              const SizedBox(height: 20),

              // 🔥 PASSWORD
              buildPassword("Password", passController),

              const SizedBox(height: 20),

              // 🔥 CONFIRM PASSWORD
              buildPassword("Confirm Password", confirmController),

              const SizedBox(height: 30),

              // 🔥 BUTTON (ĐÃ SỬA)
              ElevatedButton(
                onPressed: () async {
                  String email = emailController.text.trim();
                  String pass = passController.text.trim();
                  String confirm = confirmController.text.trim();

                  // 🔥 VALIDATE
                  if (email.isEmpty || pass.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Nhập đầy đủ thông tin")),
                    );
                    return;
                  }

                  if (!email.contains("@")) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Email không hợp lệ")),
                    );
                    return;
                  }

                  if (pass.length < 6) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Mật khẩu >= 6 ký tự")),
                    );
                    return;
                  }

                  if (pass != confirm) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Mật khẩu không khớp")),
                    );
                    return;
                  }

                  // 🔥 REGISTER
                  await AuthService.register(email, pass);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Đăng ký thành công")),
                  );

                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: orangered200,
                  minimumSize: const Size(260, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Create Account",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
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

  // 🔥 INPUT CHUNG (THÊM CONTROLLER)
  Widget buildInput(String title, String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 8),
          TextField(
            controller: controller, // 🔥 THÊM
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.white,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: silver300),
                borderRadius: BorderRadius.circular(br8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: silver300),
                borderRadius: BorderRadius.circular(br8),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 PASSWORD (THÊM CONTROLLER)
  Widget buildPassword(String title, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 8),
          TextField(
            controller: controller, // 🔥 THÊM
            obscureText: isHidden,
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              hintText: "Enter your password",
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.white,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: silver300),
                borderRadius: BorderRadius.circular(br8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: silver300),
                borderRadius: BorderRadius.circular(br8),
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  isHidden ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    isHidden = !isHidden;
                  });
                },
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}