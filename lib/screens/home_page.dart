import 'package:flutter/material.dart';
import 'package:Foododerapp/data/menu_catalog.dart';
import 'package:Foododerapp/models/menu_item_data.dart';
import 'package:Foododerapp/screens/cart_page.dart';
import 'package:Foododerapp/screens/item_detail_page.dart';
import 'package:Foododerapp/screens/notifications_page.dart';
import 'package:Foododerapp/screens/view_drink_menu.dart';
import 'package:Foododerapp/screens/view_food_menu.dart';
import 'package:Foododerapp/services/cart_store.dart';
import 'package:Foododerapp/services/notification_store.dart';
import 'package:Foododerapp/theme/tokens.dart';
import 'package:Foododerapp/widgets/cart_badge_icon.dart';
import 'package:Foododerapp/widgets/deals_and_offers.dart';
import 'package:Foododerapp/widgets/food_items.dart';
import 'package:Foododerapp/widgets/frame_component.dart';
import 'package:Foododerapp/widgets/frame_component1.dart';
import 'package:Foododerapp/widgets/frame_component2.dart';
import 'package:Foododerapp/widgets/navigation1.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  List<MenuItemData> _filteredItems = List<MenuItemData>.from(MenuCatalog.searchSuggestions);
  bool _showSuggestions = false;
  int _unreadNotifications = 0;

  @override
  void initState() {
    super.initState();
    _refreshNotificationBadge();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      CartStore.refreshItemCountNotifier();
    });
    NotificationStore.seedPromoExamplesIfNeeded().then((_) {
      if (mounted) _refreshNotificationBadge();
    });
    _searchFocusNode.addListener(() {
      if (_searchFocusNode.hasFocus) {
        _openSuggestions();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _refreshNotificationBadge() async {
    final n = await NotificationStore.unreadCount();
    if (mounted) {
      setState(() => _unreadNotifications = n);
    }
  }

  void _openSuggestions() {
    final currentQuery = _searchController.text.trim();
    setState(() {
      _showSuggestions = true;
      _filteredItems = currentQuery.isEmpty
          ? List<MenuItemData>.from(MenuCatalog.searchSuggestions)
          : MenuCatalog.search(currentQuery);
    });
  }

  void _closeSuggestions() {
    setState(() {
      _showSuggestions = false;
    });
  }

  void _searchItem(String query) {
    final trimmed = query.trim();
    setState(() {
      _showSuggestions = true;
      _filteredItems = trimmed.isEmpty
          ? List<MenuItemData>.from(MenuCatalog.searchSuggestions)
          : MenuCatalog.search(trimmed);
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _filteredItems = List<MenuItemData>.from(MenuCatalog.searchSuggestions);
      _showSuggestions = false;
    });
    _searchFocusNode.unfocus();
  }

  void _handleSuggestionTap(MenuItemData item) {
    _searchController.text = item.name;
    _searchFocusNode.unfocus();
    _closeSuggestions();
    _openDetail(context, item);
  }

  void _openDetail(BuildContext context, MenuItemData item) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ItemDetailPage(item: item)),
    ).then((_) {
      CartStore.refreshItemCountNotifier();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
        if (_searchController.text.trim().isEmpty) {
          _closeSuggestions();
        }
      },
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          bottomNavigationBar: const Navigation11(property1: 'Default'),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _header(),
                  if (_showSuggestions) _buildSearchSuggestions(),
                  const DealsAndOffers(property1: 'deals and offers'),
                  _category(context),
                  const Divider(thickness: 0.5, color: Color(0xFFE0E0E0)),
                  _recommended(context),
                  const SizedBox(height: 10),
                  const FoodItems(),
                  const SizedBox(height: 10),
                  const FrameComponent3(),
                  const SizedBox(height: 10),
                  const FrameComponent11(),
                  const SizedBox(height: 10),
                  const FrameComponent21(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchSuggestions() {
    final hasQuery = _searchController.text.trim().isNotEmpty;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: _filteredItems.isEmpty
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hasQuery ? 'No dishes found' : 'Suggestions',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      hasQuery
                          ? 'Try another keyword like pho, burger, tea, coffee, or drink.'
                          : 'Tap the search bar to explore dishes and drinks.',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              )
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          hasQuery ? 'Search results' : 'Suggested for you',
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          '${_filteredItems.length} items',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  ),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _filteredItems.length,
                    separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade200),
                    itemBuilder: (context, index) {
                      final item = _filteredItems[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            item.image,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${item.category} • ${item.price}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () => _handleSuggestionTap(item),
                      );
                    },
                  ),
                ],
              ),
      ),
    );
  }

  Widget _headerCart(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push<void>(
          context,
          MaterialPageRoute(builder: (_) => const CartPage()),
        );
        await CartStore.refreshItemCountNotifier();
      },
      child: CartIconWithBadge(
        size: 26,
        iconColor: Colors.grey.shade800,
      ),
    );
  }

  Widget _notificationBell(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push<void>(
          context,
          MaterialPageRoute(builder: (_) => const NotificationsPage()),
        );
        _refreshNotificationBadge();
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Image.asset('assets/Group-212@2x.png', width: 25),
          if (_unreadNotifications > 0)
            Positioned(
              right: -6,
              top: -6,
              child: Container(
                constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                padding: const EdgeInsets.symmetric(horizontal: 4),
                decoration: const BoxDecoration(
                  color: Color(0xFFE53935),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  _unreadNotifications > 99 ? '99+' : '$_unreadNotifications',
                  style: const TextStyle(
                    color: white,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _header() {
    return Column(
      children: [
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset('assets/Ellipse-7@2x.png', width: 35),
              const Row(
                children: [
                  Text('FOOD', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange)),
                  Text('app', style: TextStyle(fontSize: 22, color: Colors.grey)),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _headerCart(context),
                  const SizedBox(width: 14),
                  _notificationBell(context),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            controller: _searchController,
            focusNode: _searchFocusNode,
            textInputAction: TextInputAction.search,
            onTap: _openSuggestions,
            onChanged: _searchItem,
            decoration: InputDecoration(
              hintText: 'Search dishes and drinks',
              filled: true,
              fillColor: Colors.grey.shade100,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchController.text.isEmpty
                  ? const Icon(Icons.mic)
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: _clearSearch,
                    ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _category(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Choose Your Meal', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                CategoryItem(MenuCatalog.banhMi.image, MenuCatalog.banhMi.name, onTap: () => _openDetail(context, MenuCatalog.banhMi)),
                CategoryItem(MenuCatalog.pho.image, MenuCatalog.pho.name, onTap: () => _openDetail(context, MenuCatalog.pho)),
                CategoryItem(MenuCatalog.huTieu.image, MenuCatalog.huTieu.name, onTap: () => _openDetail(context, MenuCatalog.huTieu)),
                CategoryItem(MenuCatalog.riceChicken.image, MenuCatalog.riceChicken.name, onTap: () => _openDetail(context, MenuCatalog.riceChicken)),
                CategoryItem(MenuCatalog.naan.image, MenuCatalog.naan.name, onTap: () => _openDetail(context, MenuCatalog.naan)),
                CategoryItem('assets/image-2@2x.png', 'Drink', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ViewDrinkMenu()))),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _recommended(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Recommended For You', style: TextStyle(fontSize: 16)),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ViewFoodMenu())),
            child: const Text(
              'View all',
              style: TextStyle(color: Colors.orange, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String image;
  final String title;
  final VoidCallback? onTap;

  const CategoryItem(this.image, this.title, {super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          children: [
            Image.asset(image, width: 50, height: 50),
            const SizedBox(height: 5),
            Text(title, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
