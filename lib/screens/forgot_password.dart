import 'package:flutter/material.dart';
import 'package:Foododerapp/theme/tokens.dart';
import 'otp_page.dart';
import '../services/auth_service.dart'; // 🔥 THÊM

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {

  final emailController = TextEditingController();

  void sendCode() async {
    String email = emailController.text.trim();

    // 🔥 VALIDATE
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng nhập email")),
      );
      return;
    }

    if (!email.contains("@")) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email không hợp lệ")),
      );
      return;
    }

    // 🔥 CHECK EMAIL TỒN TẠI
    bool exists = await AuthService.checkEmail(email);

    if (!exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email không tồn tại")),
      );
      return;
    }
  
    // 🔥 GIỮ NGUYÊN CODE CŨ
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Mã Code của bạn là 105204"),
      ),
    );

    // 🔥 SỬA Ở ĐÂY (TRUYỀN EMAIL SANG OTP)
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OTPPage(email: email),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Forgot Password"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const SizedBox(height: 20),

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "Enter your email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: orangered200,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: sendCode,
              child: const Text("Send Code"),
            ),
          ],
        ),
      ),
    );
  }
}