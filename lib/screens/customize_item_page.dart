import 'package:flutter/material.dart';
import 'package:Foododerapp/models/menu_item_data.dart';
import 'package:Foododerapp/services/cart_store.dart';
import 'package:Foododerapp/screens/cart_page.dart';
import 'package:Foododerapp/theme/tokens.dart';

class CustomizeItemPage extends StatefulWidget {
  final MenuItemData item;

  const CustomizeItemPage({super.key, required this.item});

  @override
  State<CustomizeItemPage> createState() => _CustomizeItemPageState();
}

class _CustomizeItemPageState extends State<CustomizeItemPage> {
  late String firstChoice;
  late String secondChoice;
  final Set<String> extras = <String>{};

  int get _baseUsd {
    return int.tryParse(
          widget.item.price.replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0;
  }

  List<String> get _firstOptions {
    if (widget.item.isDrink) {
      final lower = widget.item.name.toLowerCase();
      if (lower.contains('coffee')) {
        return ['No sugar', 'Less sugar', 'Normal sugar'];
      }
      if (lower.contains('juice') || lower.contains('tea')) {
        return ['Less ice', 'Normal ice', 'Extra ice'];
      }
      return ['Small', 'Medium', 'Large'];
    }
    final lower = widget.item.name.toLowerCase();
    if (lower.contains('cake')) return ['Slice', 'Half cake', 'Whole cake'];
    if (lower.contains('burger')) return ['Single', 'Combo', 'Double'];
    return ['Small', 'Medium', 'Large'];
  }

  List<String> get _secondOptions {
    if (widget.item.isDrink) {
      return ['Regular', 'Special', 'Premium'];
    }
    final lower = widget.item.name.toLowerCase();
    if (lower.contains('rice') || lower.contains('chicken')) {
      return ['Less spicy', 'Medium spicy', 'Spicy'];
    }
    if (lower.contains('pho') ||
        lower.contains('hu tieu') ||
        lower.contains('bun')) {
      return ['Less noodle', 'Regular noodle', 'Extra noodle'];
    }
    return ['Regular', 'Chef special', 'Extra topping'];
  }

  List<String> get _extraOptions {
    if (widget.item.isDrink) {
      final lower = widget.item.name.toLowerCase();
      if (lower.contains('tea')) return ['Jelly', 'Honey', 'Lemon slice'];
      if (lower.contains('coffee')) {
        return ['Extra shot', 'Cheese foam', 'Condensed milk'];
      }
      return ['Boba', 'Aloe vera', 'Chia seeds'];
    }
    final lower = widget.item.name.toLowerCase();
    if (lower.contains('burger')) return ['Cheese', 'Egg', 'French fries'];
    if (lower.contains('cake')) {
      return ['Ice cream', 'Chocolate sauce', 'Almond'];
    }
    return ['Extra vegetables', 'Fried egg', 'Cheese'];
  }

  /// Phụ phí nhóm 1 (size / độ ngọt / đá…)
  int _firstTierAddonUsd(String option) {
    final opts = _firstOptions;
    final i = opts.indexOf(option);
    if (i < 0) return 0;
    final o0 = opts.first;

    if (o0 == 'Small') return [1, 2, 3][i.clamp(0, 2)];
    if (o0 == 'No sugar') return [0, 0, 0][i.clamp(0, 2)];
    if (o0 == 'Less ice') return [0, 0, 1][i.clamp(0, 2)];
    if (o0 == 'Single') return [0, 3, 6][i.clamp(0, 2)];
    if (o0 == 'Slice') return [0, 4, 12][i.clamp(0, 2)];

    return [1, 2, 3][i.clamp(0, 2)];
  }

  /// Phụ phí nhóm 2 (style / mức độ…)
  int _secondTierAddonUsd(String option) {
    final i = _secondOptions.indexOf(option);
    if (i < 0) return 0;
    return [0, 1, 2][i.clamp(0, 2)];
  }

  /// Mỗi extra: mặc định +\$1, một số món +\$2
  int _extraAddonUsd(String extra) {
    const premium = {
      'Extra shot',
      'Cheese foam',
      'Condensed milk',
      'French fries',
      'Chocolate sauce',
      'Ice cream',
      'Egg',
      'Cheese',
    };
    return premium.contains(extra) ? 2 : 1;
  }

  int get _extrasTotalUsd =>
      extras.fold<int>(0, (s, e) => s + _extraAddonUsd(e));

  int get _totalUsd =>
      _baseUsd +
      _firstTierAddonUsd(firstChoice) +
      _secondTierAddonUsd(secondChoice) +
      _extrasTotalUsd;

  String get _priceString => '$_totalUsd USD';

  String get _firstSectionTitle =>
      widget.item.isDrink ? 'Choose your preference' : 'Choose your size';

  @override
  void initState() {
    super.initState();
    firstChoice = _firstOptions.first;
    secondChoice = _secondOptions.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Customize', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    widget.item.image,
                    width: 88,
                    height: 88,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.item.name,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _priceString,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.orange,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Gốc ${widget.item.price} + tuỳ chọn',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _sectionTitle(_firstSectionTitle),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: _firstOptions.map((option) {
                final add = _firstTierAddonUsd(option);
                return ChoiceChip(
                  label: Text(
                    add > 0 ? '$option (+\$$add)' : option,
                    style: const TextStyle(fontSize: 13),
                  ),
                  selected: firstChoice == option,
                  selectedColor: Colors.orange.shade100,
                  onSelected: (_) => setState(() => firstChoice = option),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            _sectionTitle(
                widget.item.isDrink ? 'Flavor style' : 'Cooking style'),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: _secondOptions.map((option) {
                final add = _secondTierAddonUsd(option);
                return ChoiceChip(
                  label: Text(
                    add > 0 ? '$option (+\$$add)' : option,
                    style: const TextStyle(fontSize: 13),
                  ),
                  selected: secondChoice == option,
                  selectedColor: Colors.orange.shade100,
                  onSelected: (_) => setState(() => secondChoice = option),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            _sectionTitle('Extras'),
            ..._extraOptions.map((extra) {
              final add = _extraAddonUsd(extra);
              return CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('$extra (+\$$add)'),
                activeColor: Colors.orange,
                value: extras.contains(extra),
                onChanged: (value) {
                  setState(() {
                    if (value ?? false) {
                      extras.add(extra);
                    } else {
                      extras.remove(extra);
                    }
                  });
                },
              );
            }),
            const SizedBox(height: 16),
            _priceNoticeCard(),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final customSummary =
                      [firstChoice, secondChoice, ...extras].join(' • ');
                  await CartStore.addMenuItem(
                    widget.item,
                    quantity: 1,
                    customization: customSummary,
                    priceOverride: _priceString,
                  );
                  if (!mounted) return;
                  final messenger = ScaffoldMessenger.of(context);
                  final navigator = Navigator.of(context);
                  navigator.pop();
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(
                        'Đã thêm "${widget.item.name}" vào giỏ — $_priceString',
                      ),
                      duration: const Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                      action: SnackBarAction(
                        label: 'View Cart',
                        textColor: Colors.white,
                        onPressed: () {
                          navigator.push(
                            MaterialPageRoute(
                              builder: (_) => const CartPage(),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  'Thêm vào giỏ — $_priceString',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceNoticeCard() {
    final a = _firstTierAddonUsd(firstChoice);
    final b = _secondTierAddonUsd(secondChoice);
    final ex = _extrasTotalUsd;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: orangered200.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.receipt_long_outlined,
                  color: Colors.orange.shade800, size: 22),
              const SizedBox(width: 8),
              Text(
                'Thông báo giá sau khi custom',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Colors.orange.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _breakRow('Giá món gốc', _baseUsd, isBase: true),
          if (a > 0) _breakRow('+ $firstChoice', a),
          if (b > 0) _breakRow('+ $secondChoice', b),
          if (extras.isNotEmpty) _breakRow('+ Extras (${extras.length})', ex),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tổng sau tuỳ chỉnh',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Colors.grey.shade900,
                ),
              ),
              Text(
                '\$$_totalUsd USD',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: orangered200,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Giá trên đã gồm mọi lựa chọn bạn đánh dấu. Số tiền này sẽ được dùng khi thêm vào giỏ và thanh toán.',
            style: TextStyle(
              fontSize: 12,
              height: 1.35,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _breakRow(String label, int amountUsd, {bool isBase = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
              child: Text(label,
                  style: TextStyle(color: Colors.grey.shade800))),
          Text(
            isBase ? '\$$amountUsd USD' : '+\$$amountUsd USD',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      );
}
