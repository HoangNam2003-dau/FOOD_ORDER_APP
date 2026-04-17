import 'package:flutter/material.dart';
import 'package:Foododerapp/models/cart_line.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/order_model.dart';
import 'package:Foododerapp/services/notification_store.dart';
import 'package:Foododerapp/services/cart_store.dart';
import 'package:Foododerapp/screens/my_orders_page.dart';

class CheckoutPage extends StatefulWidget {
  final List<CartLine> lines;
  final int subtotalUsd;
  final int discountUsd;
  final String? appliedPromoCode;

  const CheckoutPage({
    super.key,
    required this.lines,
    required this.subtotalUsd,
    required this.discountUsd,
    this.appliedPromoCode,
  });

  int get grandTotalUsd =>
      (subtotalUsd - discountUsd).clamp(0, 1 << 30);

  int get totalItemCount =>
      lines.fold<int>(0, (a, b) => a + b.quantity);

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final addressController = TextEditingController();
  final noteController = TextEditingController();

  String paymentMethod = 'Cash on delivery';

  @override
  void dispose() {
    addressController.dispose();
    noteController.dispose();
    super.dispose();
  }

  String _lineSummary() {
    return widget.lines
        .map((e) {
          final extra = (e.customization != null && e.customization!.isNotEmpty)
              ? ' — ${e.customization}'
              : '';
          return '• ${e.name} ×${e.quantity}$extra (\$${e.lineTotalUsd})';
        })
        .join('\n');
  }

  Future<void> saveOrder() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList("orders") ?? [];

    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final order = OrderModel(
      id: id,
      name: 'Đơn hàng (${widget.lines.length} loại)',
      price: widget.grandTotalUsd,
      quantity: widget.totalItemCount,
      address: addressController.text,
      status: "Đang giao",
      lineSummary: _lineSummary(),
      appliedPromo: widget.appliedPromoCode,
    );

    list.add(jsonEncode(order.toJson()));
    await prefs.setStringList("orders", list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,
              color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title:
            const Text('Checkout', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Món đã chọn',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            ...widget.lines.map((line) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 12,
                            offset: const Offset(0, 4))
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            line.image,
                            width: 64,
                            height: 64,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(line.name,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                              if (line.customization != null &&
                                  line.customization!.isNotEmpty)
                                Text(
                                  line.customization!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              Text(
                                '${line.price} × ${line.quantity} = \$${line.lineTotalUsd} USD',
                                style: const TextStyle(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )),

            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Tạm tính'),
                      Text('\$${widget.subtotalUsd} USD'),
                    ],
                  ),
                  if (widget.discountUsd > 0) ...[
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Giảm giá${widget.appliedPromoCode != null ? ' (${widget.appliedPromoCode})' : ''}',
                          style: TextStyle(color: Colors.green.shade800),
                        ),
                        Text(
                          '-\$${widget.discountUsd} USD',
                          style: TextStyle(
                              color: Colors.green.shade800,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Tổng thanh toán',
                          style: TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 16)),
                      Text(
                        '\$${widget.grandTotalUsd} USD',
                        style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                            color: Colors.orange),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text('Delivery address',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            TextField(
              controller: addressController,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: 'Enter your address manually',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),

            const SizedBox(height: 20),

            const Text('Payment method',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700)),
            RadioListTile<String>(
              value: 'Cash on delivery',
              groupValue: paymentMethod,
              activeColor: Colors.orange,
              onChanged: (value) =>
                  setState(() => paymentMethod = value!),
              title: const Text('Cash on delivery'),
            ),
            RadioListTile<String>(
              value: 'Banking / E-Wallet',
              groupValue: paymentMethod,
              activeColor: Colors.orange,
              onChanged: (value) =>
                  setState(() => paymentMethod = value!),
              title: const Text('Banking / E-Wallet'),
            ),

            const SizedBox(height: 8),

            const Text('Note',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            TextField(
              controller: noteController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Add note for your order',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (addressController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text(
                              'Please enter delivery address.')),
                    );
                    return;
                  }

                  if (widget.lines.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Giỏ hàng trống.')),
                    );
                    return;
                  }

                  await saveOrder();

                  final names =
                      widget.lines.map((e) => e.name).toSet().length == 1
                          ? widget.lines.first.name
                          : '${widget.lines.length} món';
                  await NotificationStore.addOrderPlaced(
                    itemName: names,
                    quantity: widget.totalItemCount,
                  );

                  await CartStore.clear();

                  final action = await showDialog<String>(
                    context: context,
                    barrierDismissible: false,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('Order placed successfully'),
                      content: Text(
                        'Đơn của bạn ($names) đã được ghi nhận.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop('ok'),
                          child: const Text('OK'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop('my_order'),
                          child: const Text('My Order'),
                        ),
                      ],
                    ),
                  );

                  if (!mounted) return;

                  if (action == 'my_order') {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      'home_page',
                      (route) => false,
                    );

                    await Future<void>.delayed(const Duration(milliseconds: 50));
                    if (!context.mounted) return;
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => MyOrdersPage(),
                      ),
                    );
                  } else {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      'home_page',
                      (route) => false,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding:
                      const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Place order',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
