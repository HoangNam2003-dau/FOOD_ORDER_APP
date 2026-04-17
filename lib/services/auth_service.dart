import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {

  // 🔥 REGISTER
  static Future<void> register(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList("users") ?? [];

    email = email.trim(); // 🔥 FIX

    List users = list.map((e) => jsonDecode(e)).toList();

    // 🔥 CHECK TRÙNG EMAIL
    for (var u in users) {
      if (u["email"] == email) {
        return; // đã tồn tại → không thêm
      }
    }

    users.add({
      "email": email,
      "password": password,
    });

    final newList = users.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList("users", newList);
  }

  // 🔥 LOGIN
  static Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList("users") ?? [];

    email = email.trim(); // 🔥 FIX

    for (var e in list) {
      final user = jsonDecode(e);
      if (user["email"] == email && user["password"] == password) {

        // 🔥 LƯU SESSION
        await prefs.setString("current_user", email);

        return true;
      }
    }
    return false;
  }

  // 🔥 CHECK EMAIL
  static Future<bool> checkEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList("users") ?? [];

    email = email.trim(); // 🔥 FIX

    for (var e in list) {
      final user = jsonDecode(e);
      if (user["email"] == email) {
        return true;
      }
    }
    return false;
  }

  // 🔥 RESET PASSWORD
  static Future<void> resetPassword(String email, String newPassword) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList("users") ?? [];

    email = email.trim(); // 🔥 FIX

    List<String> updated = [];

    for (var e in list) {
      final user = jsonDecode(e);

      if (user["email"] == email) {
        user["password"] = newPassword;
      }

      updated.add(jsonEncode(user));
    }

    await prefs.setStringList("users", updated);
  }

  // 🔥 LOGOUT (THÊM)
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("current_user");
  }
}