import 'package:Foododerapp/models/menu_item_data.dart';

class CartLine {
  final String id;
  final String name;
  final String image;
  final String price;
  final String description;
  final String category;
  final int quantity;
  final String? customization;

  const CartLine({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.description,
    required this.category,
    required this.quantity,
    this.customization,
  });

  factory CartLine.fromMenu(
    MenuItemData m, {
    int quantity = 1,
    String? customization,
    String? priceOverride,
  }) {
    return CartLine(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: m.name,
      image: m.image,
      price: priceOverride ?? m.price,
      description: m.description,
      category: m.category,
      quantity: quantity,
      customization: customization,
    );
  }

  MenuItemData toMenuItemData() {
    return MenuItemData(
      name: name,
      image: image,
      price: price,
      description: description,
      category: category,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'image': image,
        'price': price,
        'description': description,
        'category': category,
        'quantity': quantity,
        'customization': customization,
      };

  factory CartLine.fromJson(Map<String, dynamic> json) {
    return CartLine(
      id: json['id'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
      price: json['price'] as String,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? 'Food',
      quantity: json['quantity'] as int? ?? 1,
      customization: json['customization'] as String?,
    );
  }

  CartLine copyWith({int? quantity}) {
    return CartLine(
      id: id,
      name: name,
      image: image,
      price: price,
      description: description,
      category: category,
      quantity: quantity ?? this.quantity,
      customization: customization,
    );
  }

  /// Giá một đơn vị (USD int) từ chuỗi kiểu "5 USD"
  int get unitPriceUsd {
    return int.tryParse(price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
  }

  int get lineTotalUsd => unitPriceUsd * quantity;
}
