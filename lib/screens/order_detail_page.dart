import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/order_model.dart';

import 'package:Foododerapp/services/notification_store.dart';



class OrderDetailPage extends StatelessWidget {

  final OrderModel order;



  const OrderDetailPage({super.key, required this.order});



  bool _matchesOrder(Map<String, dynamic> data) {

    if (data['id'] != null && data['id'] == order.id) return true;

    return data['name'] == order.name && data['address'] == order.address;

  }



  Future<void> updateStatus(BuildContext context) async {

    final prefs = await SharedPreferences.getInstance();

    final list = prefs.getStringList("orders") ?? [];



    final updatedList = <String>[];



    for (var e in list) {

      var data = jsonDecode(e) as Map<String, dynamic>;



      if (_matchesOrder(data)) {

        data["status"] = "Đã nhận";

      }



      updatedList.add(jsonEncode(data));

    }



    await prefs.setStringList("orders", updatedList);



    await NotificationStore.addOrderCompleted(itemName: order.name);



    ScaffoldMessenger.of(context).showSnackBar(

      const SnackBar(content: Text("Đã nhận hàng thành công")),

    );



    Navigator.pop(context);

  }



  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("Order Detail"),

        centerTitle: true,

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text("Tên đơn: ${order.name}",

                style: const TextStyle(fontSize: 18)),



            const SizedBox(height: 10),



            if (order.lineSummary != null &&

                order.lineSummary!.trim().isNotEmpty) ...[

              const Text("Chi tiết món:",

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),

              const SizedBox(height: 6),

              Text(

                order.lineSummary!,

                style: TextStyle(

                  fontSize: 15,

                  height: 1.4,

                  color: Colors.grey.shade800,

                ),

              ),

              const SizedBox(height: 10),

            ],



            Text("Tổng số món (cộng SL): ${order.quantity}",

                style: const TextStyle(fontSize: 18)),



            const SizedBox(height: 10),



            Text("Tổng thanh toán: \$${order.price} USD",

                style: const TextStyle(fontSize: 18)),



            if (order.appliedPromo != null &&

                order.appliedPromo!.isNotEmpty) ...[

              const SizedBox(height: 10),

              Text(

                "Mã đã dùng: ${order.appliedPromo}",

                style: TextStyle(

                  fontSize: 16,

                  color: Colors.green.shade800,

                  fontWeight: FontWeight.w600,

                ),

              ),

            ],



            const SizedBox(height: 10),



            Text("Địa chỉ giao: ${order.address}",

                style: const TextStyle(fontSize: 18)),



            const SizedBox(height: 10),



            Text("Trạng thái: ${order.status}",

                style: TextStyle(

                  fontSize: 18,

                  color: order.status == "Đã nhận"

                      ? Colors.green

                      : Colors.orange,

                  fontWeight: FontWeight.bold,

                )),



            const SizedBox(height: 30),



            if (order.status != "Đã nhận")

              SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  onPressed: () => updateStatus(context),

                  style: ElevatedButton.styleFrom(

                    backgroundColor: Colors.green,

                    padding: const EdgeInsets.symmetric(vertical: 14),

                  ),

                  child: const Text(

                    "Đã nhận hàng",

                    style: TextStyle(color: Colors.white),

                  ),

                ),

              ),

          ],

        ),

      ),

    );

  }

}

