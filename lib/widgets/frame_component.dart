import 'package:flutter/material.dart';
import 'package:Foododerapp/models/menu_item_data.dart';
import 'package:Foododerapp/screens/item_detail_page.dart';

class FrameComponent3 extends StatelessWidget {
  const FrameComponent3({super.key});

  @override
  Widget build(BuildContext context) {
    return _HomeMenuCard(
      item: const MenuItemData(
        name: 'Canh Chua',
        image: 'assets/Rectangle-171@2x.png',
        price: '10\$',
        description: 'Traditional sour soup with fresh herbs and rich broth.',
        category: 'Food',
      ),
      rating: '5.0',
      reviews: '1.2K',
      ingredients: '20 ingredients • 30 mins',
    );
  }
}

class _HomeMenuCard extends StatelessWidget {
  final MenuItemData item;
  final String rating;
  final String reviews;
  final String ingredients;

  const _HomeMenuCard({
    required this.item,
    required this.rating,
    required this.reviews,
    required this.ingredients,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ItemDetailPage(item: item)),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(item.image, width: double.infinity, height: 160, fit: BoxFit.cover),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(item.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
                        Text(item.price, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.orange)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('Da Nang', style: TextStyle(color: Colors.grey.shade700)),
                    const SizedBox(height: 6),
                    Text(ingredients, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.orange.shade400, size: 16),
                        const SizedBox(width: 4),
                        Text(rating, style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(width: 8),
                        Text('($reviews)', style: TextStyle(color: Colors.grey.shade600)),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
