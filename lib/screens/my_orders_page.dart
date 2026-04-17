import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/order_model.dart';
import 'order_detail_page.dart';

class MyOrdersPage extends StatefulWidget {
  const MyOrdersPage({super.key});

  @override
  State<MyOrdersPage> createState() => _MyOrdersPageState();
}

class _MyOrdersPageState extends State<MyOrdersPage> {
  List<OrderModel> orders = [];

  @override
  void initState() {
    super.initState();
    loadOrders();
  }

  Future<void> loadOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList("orders") ?? [];

    setState(() {
      orders = data.map((e) {
        return OrderModel.fromJson(jsonDecode(e));
      }).toList();
    });
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "Đã nhận":
        return Colors.green;
      case "Đang giao":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
        centerTitle: true,
      ),
      body: orders.isEmpty
          ? const Center(child: Text("Chưa có đơn hàng"))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final o = orders[index];

                return Card(
  margin: const EdgeInsets.all(10),
  child: ListTile(
    onTap: () async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OrderDetailPage(order: o),
        ),
      );
      loadOrders();
    },
    title: Text(o.name),
    subtitle: Text("Giá: ${o.price} | SL: ${o.quantity}"),
    trailing: Text(
      o.status,
      style: TextStyle(
        color: getStatusColor(o.status),
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
);
              },
            ),
    );
  }
}