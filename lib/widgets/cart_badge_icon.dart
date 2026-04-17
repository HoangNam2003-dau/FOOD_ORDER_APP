import 'package:flutter/material.dart';

import 'package:Foododerapp/services/cart_store.dart';
import 'package:Foododerapp/theme/tokens.dart';

/// Icon giỏ + badge số món, đồng bộ qua [CartStore.itemCountNotifier].
class CartIconWithBadge extends StatelessWidget {
  const CartIconWithBadge({
    super.key,
    this.size = 24,
    this.iconColor,
  });

  final double size;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: CartStore.itemCountNotifier,
      builder: (context, count, _) {
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: size,
              color: iconColor,
            ),
            if (count > 0)
              Positioned(
                right: -8,
                top: -6,
                child: _CountBadge(count: count),
              ),
          ],
        );
      },
    );
  }
}

class _CountBadge extends StatelessWidget {
  final int count;

  const _CountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    final text = count > 99 ? '99+' : '$count';
    return Container(
      constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: const BoxDecoration(
        color: Color(0xFFE53935),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: white,
          fontSize: 9,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );
  }
}
