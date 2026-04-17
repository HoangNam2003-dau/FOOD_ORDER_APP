import 'package:Foododerapp/models/menu_item_data.dart';

/// Nguồn dữ liệu món ăn/đồ uống dùng chung cho toàn app.
///
/// Mục tiêu:
/// - gom toàn bộ món hiện có trong project vào một nơi
/// - tránh phải khai báo rải rác ở nhiều màn hình/widget
/// - tiện tái sử dụng cho search, menu, recommendation, cart...
class MenuCatalog {
  const MenuCatalog._();

  // =========================
  // Food
  // =========================
  static const MenuItemData banhMi = MenuItemData(
    name: 'Banh Mi',
    image: 'assets/banhmi.png',
    price: '3 USD',
    description: 'Crispy Vietnamese baguette with fresh filling.',
    category: 'Food',
  );

  static const MenuItemData pho = MenuItemData(
    name: 'Pho',
    image: 'assets/Rectangle-189@2x.png',
    price: '5 USD',
    description: 'Traditional Vietnamese pho with aromatic broth.',
    category: 'Food',
  );

  static const MenuItemData huTieu = MenuItemData(
    name: 'Hu Tieu',
    image: 'assets/image-19@2x.png',
    price: '5 USD',
    description: 'Southern noodle soup with savory broth and toppings.',
    category: 'Food',
  );

  static const MenuItemData riceChicken = MenuItemData(
    name: 'Rice Chicken',
    image: 'assets/image@2x.png',
    price: '6 USD',
    description: 'Chicken rice meal served hot and flavorful.',
    category: 'Food',
  );

  static const MenuItemData naan = MenuItemData(
    name: 'Naan',
    image: 'assets/image-1@2x.png',
    price: '2 USD',
    description: 'Soft naan bread baked fresh every day.',
    category: 'Food',
  );

  static const MenuItemData friedRice = MenuItemData(
    name: 'Fried Rice',
    image: 'assets/Rice-Prices@2x.png',
    price: '3 USD',
    description: 'Savory fried rice with vegetables and house seasoning.',
    category: 'Food',
  );

  static const MenuItemData chocolateCake = MenuItemData(
    name: 'Chocolate Cake',
    image: 'assets/Rectangle-191-1@2x.png',
    price: '5 USD',
    description: 'Soft chocolate cake finished with rich cream.',
    category: 'Food',
  );

  static const MenuItemData vegBurger = MenuItemData(
    name: 'Veg Burger',
    image: 'assets/Rectangle-191-2@2x.png',
    price: '3 USD',
    description: 'Crispy veggie burger with fresh toppings.',
    category: 'Food',
  );

  static const MenuItemData grillChicken = MenuItemData(
    name: 'Grill Chicken',
    image: 'assets/image-20@2x.png',
    price: '5 USD',
    description: 'Grilled chicken with fragrant spices.',
    category: 'Food',
  );

  static const MenuItemData canhChua = MenuItemData(
    name: 'Canh Chua',
    image: 'assets/image-21@2x.png',
    price: '5 USD',
    description: 'Vietnamese sour soup with herbs and vegetables.',
    category: 'Food',
  );

  static const MenuItemData bunBoHue = MenuItemData(
    name: 'Bun Bo Hue',
    image: 'assets/image-10@2x.png',
    price: '5 USD',
    description: 'Spicy beef noodle soup from Hue.',
    category: 'Food',
  );

  static const MenuItemData spaghetti = MenuItemData(
    name: 'Spaghetti',
    image: 'assets/image-18@2x.png',
    price: '5 USD',
    description: 'Classic spaghetti served with rich sauce.',
    category: 'Food',
  );

  static const MenuItemData kimbap = MenuItemData(
    name: 'KimBap',
    image: 'assets/image-17@2x.png',
    price: '5 USD',
    description: 'Korean rice rolls filled with vegetables and meat.',
    category: 'Food',
  );

  static const MenuItemData pizza = MenuItemData(
    name: 'Pizza',
    image: 'assets/Rectangle-171-1@2x.png',
    price: '5 USD',
    description: 'Cheesy pizza with a crispy crust.',
    category: 'Food',
  );

  static const MenuItemData burger = MenuItemData(
    name: 'Burger',
    image: 'assets/Rectangle-171-2@2x.png',
    price: '5 USD',
    description: 'Juicy burger served with fresh vegetables.',
    category: 'Food',
  );

  // =========================
  // Drinks
  // =========================
  static const MenuItemData sugarcaneJuice = MenuItemData(
    name: 'Sugarcane juice',
    image: 'assets/image-22@2x.png',
    price: '1 USD',
    description: 'Refreshing sugarcane juice served cold.',
    category: 'Drink',
  );

  static const MenuItemData kumquatTea = MenuItemData(
    name: 'Kumquat tea',
    image: 'assets/image-24@2x.png',
    price: '1 USD',
    description: 'Light tea with fresh kumquat flavor.',
    category: 'Drink',
  );

  static const MenuItemData matchaLatte = MenuItemData(
    name: 'Matcha Latte',
    image: 'assets/image-26@2x.png',
    price: '2 USD',
    description: 'Creamy matcha latte with rich green tea taste.',
    category: 'Drink',
  );

  static const MenuItemData saltedCoffee = MenuItemData(
    name: 'Salted coffee',
    image: 'assets/image-28@2x.png',
    price: '1.5 USD',
    description: 'Vietnamese salted coffee with smooth foam.',
    category: 'Drink',
  );

  static const MenuItemData lemonTea = MenuItemData(
    name: 'Lemon Tea',
    image: 'assets/image-24@2x.png',
    price: '1 USD',
    description: 'Sweet and tangy lemon tea.',
    category: 'Drink',
  );

  static const MenuItemData freshJuice = MenuItemData(
    name: 'Fresh Juice',
    image: 'assets/image-22@2x.png',
    price: '2 USD',
    description: 'Freshly squeezed juice with natural sweetness.',
    category: 'Drink',
  );

  /// Toàn bộ món/đồ uống hiện có trong project.
  static const List<MenuItemData> allItems = [
    banhMi,
    pho,
    huTieu,
    riceChicken,
    naan,
    friedRice,
    chocolateCake,
    vegBurger,
    grillChicken,
    canhChua,
    bunBoHue,
    spaghetti,
    kimbap,
    pizza,
    burger,
    sugarcaneJuice,
    kumquatTea,
    matchaLatte,
    saltedCoffee,
    lemonTea,
    freshJuice,
  ];

  static const List<MenuItemData> foods = [
    banhMi,
    pho,
    huTieu,
    riceChicken,
    naan,
    friedRice,
    chocolateCake,
    vegBurger,
    grillChicken,
    canhChua,
    bunBoHue,
    spaghetti,
    kimbap,
    pizza,
    burger,
  ];

  static const List<MenuItemData> drinks = [
    sugarcaneJuice,
    kumquatTea,
    matchaLatte,
    saltedCoffee,
    lemonTea,
    freshJuice,
  ];

  /// Nhóm món phù hợp để gợi ý nhanh trên Home/Search.
  static const List<MenuItemData> searchSuggestions = [
    pho,
    banhMi,
    friedRice,
    burger,
    pizza,
    matchaLatte,
    saltedCoffee,
    freshJuice,
  ];

  /// Tìm theo tên, không phân biệt hoa thường.
  static MenuItemData? findByName(String name) {
    try {
      return allItems.firstWhere(
        (item) => item.name.toLowerCase() == name.trim().toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  /// Tìm gần đúng theo từ khóa cho chức năng search.
  static List<MenuItemData> search(String query) {
    final keyword = query.trim().toLowerCase();

    if (keyword.isEmpty) return allItems;

    return allItems.where((item) {
      return item.name.toLowerCase().contains(keyword) ||
          item.description.toLowerCase().contains(keyword) ||
          item.category.toLowerCase().contains(keyword);
    }).toList();
  }
}
