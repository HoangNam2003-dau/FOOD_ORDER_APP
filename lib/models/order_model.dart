class OrderModel {
  final String id;
  final String name;
  final int price;
  final int quantity;
  final String address;
  final String status;
  final String? lineSummary;
  final String? appliedPromo;

  OrderModel({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.address,
    required this.status,
    this.lineSummary,
    this.appliedPromo,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "quantity": quantity,
      "address": address,
      "status": status,
      if (lineSummary != null) "lineSummary": lineSummary,
      if (appliedPromo != null) "appliedPromo": appliedPromo,
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final name = json["name"] as String;
    final address = json["address"] as String;
    return OrderModel(
      id: json["id"] as String? ?? 'legacy_${name}_$address',
      name: name,
      price: (json["price"] as num).toInt(),
      quantity: (json["quantity"] as num).toInt(),
      address: address,
      status: json["status"] as String,
      lineSummary: json["lineSummary"] as String?,
      appliedPromo: json["appliedPromo"] as String?,
    );
  }
}
