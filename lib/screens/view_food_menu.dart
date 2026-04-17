import 'package:flutter/material.dart';
import 'package:Foododerapp/data/menu_catalog.dart';
import 'package:Foododerapp/models/menu_item_data.dart';
import 'package:Foododerapp/screens/item_detail_page.dart';
import 'package:Foododerapp/screens/view_drink_menu.dart';

class ViewFoodMenu extends StatelessWidget {
  const ViewFoodMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final items = MenuCatalog.foods;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Food Menu', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w500)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, size: 20, color: Colors.black),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ViewDrinkMenu())),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 15,
          childAspectRatio: 0.72,
        ),
        itemBuilder: (context, index) => _FoodCard(item: items[index]),
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  final MenuItemData item;
  const _FoodCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ItemDetailPage(item: item))),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(item.image, height: 120, width: double.infinity, fit: BoxFit.cover),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(item.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Pr : ${item.price}', style: const TextStyle(fontSize: 12)),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
