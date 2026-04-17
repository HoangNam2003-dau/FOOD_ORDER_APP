import 'package:flutter/material.dart';
import 'package:Foododerapp/theme/tokens.dart';
import 'package:Foododerapp/screens/cart_page.dart';
import 'package:Foododerapp/screens/favorites_page.dart';
import 'package:Foododerapp/services/cart_store.dart';
import 'package:Foododerapp/widgets/cart_badge_icon.dart';

class Navigation11 extends StatefulWidget {
  const Navigation11({super.key, this.property1 = "Default"});

  final String property1;

  @override
  State<Navigation11> createState() => _Navigation11State();
}

class _Navigation11State extends State<Navigation11> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = _indexFromProperty(widget.property1);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      CartStore.refreshItemCountNotifier();
    });
  }

  int _indexFromProperty(String property) {
    switch (property.toLowerCase()) {
      case 'favorites':
        return 1;
      case 'cart':
        return 2;
      case 'profile':
        return 3;
      case 'default':
      default:
        return 0;
    }
  }

  void onTap(int index) {
    if (index == currentIndex) return;
    setState(() {
      currentIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.pushNamed(context, 'home_page');
        break;

      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FavoritesPage()),
        );
        break;

      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CartPage()),
        ).then((_) {
          CartStore.refreshItemCountNotifier();
        });
        break;

      case 3:
        Navigator.pushNamed(context, '/user_profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: orangered200,
      unselectedItemColor: Colors.grey,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          label: "Favorites",
        ),
        BottomNavigationBarItem(
          icon: CartIconWithBadge(size: 24),
          label: "Cart",
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: "Profile",
        ),
      ],
    );
  }
}
