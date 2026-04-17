import 'package:flutter/material.dart';
import 'package:Foododerapp/theme/tokens.dart';

class EditProfilePage extends StatefulWidget {
  final String name;
  final String address;
  final String phone;

  const EditProfilePage({
    super.key,
    required this.name,
    required this.address,
    required this.phone,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {

  late TextEditingController nameController;
  late TextEditingController addressController;
  late TextEditingController phoneController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.name);
    addressController = TextEditingController(text: widget.address);
    phoneController = TextEditingController(text: widget.phone);
  }

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  // ===== INPUT FIELD =====
  Widget field(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),

        const SizedBox(height: 5),

        TextField(
          controller: controller,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,

            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 14),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: orangered200),
            ),
          ),
        ),

        const SizedBox(height: 15),
      ],
    );
  }

  // ===== DOUBLE FIELD (KHÔNG DÙNG CONTROLLER MỚI NỮA) =====
  Widget doubleField(String l1, String l2) {
    return Row(
      children: [
        Expanded(child: field(l1, TextEditingController())),
        const SizedBox(width: 10),
        Expanded(child: field(l2, TextEditingController())),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Edit Profile"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [

              const CircleAvatar(
                radius: 40,
                child: Text("D"),
              ),

              const SizedBox(height: 5),

              const Text(
                "Change Picture",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 15),

              field("Name", nameController),
              field("Address", addressController),
              field("Mobile Number", phoneController),

              doubleField("Pincode", "Gender"),
              doubleField("City", "State"),

              const SizedBox(height: 20),

              // ===== SAVE BUTTON =====
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: orangered200,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
  if (!mounted) return;

  Future.microtask(() {
    Navigator.pop(context, {
      "name": nameController.text,
      "address": addressController.text,
      "phone": phoneController.text,
    });
  });
},
                child: const Text(
                  "SAVE",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}