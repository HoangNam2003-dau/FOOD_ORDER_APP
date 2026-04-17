import 'package:flutter/foundation.dart';

@immutable
class MenuItemData {
  final String name;
  final String image;
  final String price;
  final String description;
  final String category;

  const MenuItemData({
    required this.name,
    required this.image,
    required this.price,
    required this.description,
    required this.category,
  });

  String get id => '${category.toLowerCase()}::${name.toLowerCase()}';

  bool get isDrink => category.toLowerCase() == 'drink';

  Map<String, dynamic> toJson() => {
        'name': name,
        'image': image,
        'price': price,
        'description': description,
        'category': category,
      };

  factory MenuItemData.fromJson(Map<String, dynamic> json) {
    return MenuItemData(
      name: (json['name'] ?? '').toString(),
      image: (json['image'] ?? '').toString(),
      price: (json['price'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      category: (json['category'] ?? '').toString(),
    );
  }
}
