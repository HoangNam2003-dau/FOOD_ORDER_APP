import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ thêm
import 'login_page.dart'; // ✅ thêm
import 'edit_profile.dart';
import 'user_detail.dart';
import 'my_orders_page.dart';
import 'notifications_page.dart';
import 'my_voucher_page.dart';
import 'package:Foododerapp/services/voucher_store.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  String name = "Duy Phuoc";
  String address = "Da Nang";
  String phone = "0123456789";
  int voucherCount = 0;

  @override
  void initState() {
    super.initState();
    _loadVoucherCount();
  }

  Future<void> _loadVoucherCount() async {
    final count = await VoucherStore.count();
    if (!mounted) return;
    setState(() {
      voucherCount = count;
    });
  }

  Widget item(IconData icon, String text, VoidCallback onTap, {String? trailingText}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      trailing: trailingText == null
          ? null
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                trailingText,
                style: TextStyle(
                  color: Colors.orange.shade800,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
      onTap: onTap,
    );
  }

  // ===== GO EDIT =====
  void goEdit() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfilePage(
          name: name,
          address: address,
          phone: phone,
        ),
      ),
    );

    if (!mounted) return;

    if (result != null) {
      setState(() {
        name = result["name"];
        address = result["address"];
        phone = result["phone"];
      });
    }
  }

  // ===== LOGOUT =====
  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("current_user");

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 10)
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            // ===== USER CARD =====
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[100],
              ),
              child: Row(
                children: [

                  const CircleAvatar(
                    radius: 25,
                    child: Text("D"),
                  ),

                  const SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // CLICK NAME → DETAIL
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UserDetailPage(
                                name: name,
                                address: address,
                                phone: phone,
                              ),
                            ),
                          );
                        },
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Text(
                        phone,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ===== MENU =====
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[100],
              ),
              child: Column(
                children: [
                  item(Icons.edit, "Edit Profile", goEdit),
                  item(Icons.notifications, "Notification", () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const NotificationsPage()),
                    );
                    await _loadVoucherCount();
                  }),
                  item(Icons.shopping_bag, "My orders", () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const MyOrdersPage()),
  );
}),
                  item(Icons.account_balance, "Bank Details", () {}),
                  item(
                    Icons.card_giftcard,
                    "My Voucher",
                    () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MyVoucherPage()),
                      );
                      await _loadVoucherCount();
                    },
                    trailingText: voucherCount.toString(),
                  ),
                  item(Icons.star, "Rate Food", () {}),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ===== SETTINGS =====
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[100],
              ),
              child: Column(
                children: [
                  item(Icons.settings, "Settings", () {}),
                  item(Icons.help, "Help & Support", () {}),

                  // 🔥 FIX LOGOUT
                  item(Icons.logout, "Logout", logout),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}