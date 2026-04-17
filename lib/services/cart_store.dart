import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:Foododerapp/models/cart_line.dart';
import 'package:Foododerapp/models/menu_item_data.dart';

class CartStore {
  static const _linesKey = 'cart_lines';
  static const _promoKey = 'cart_applied_promo';

  /// Tổng số món (cộng SL từng dòng) — dùng cho badge Home / bottom bar.
  static final ValueNotifier<int> itemCountNotifier = ValueNotifier<int>(0);

  static void _syncCountFromLines(List<CartLine> lines) {
    itemCountNotifier.value =
        lines.fold<int>(0, (a, b) => a + b.quantity);
  }

  static Future<void> refreshItemCountNotifier() async {
    final lines = await loadLines();
    _syncCountFromLines(lines);
  }

  static Future<List<CartLine>> loadLines() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_linesKey) ?? [];
    return raw
        .map((e) => CartLine.fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  static Future<void> _saveLines(List<CartLine> lines) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _linesKey,
      lines.map((e) => jsonEncode(e.toJson())).toList(),
    );
    _syncCountFromLines(lines);
  }

  static Future<String?> loadAppliedPromoCode() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getString(_promoKey);
    if (s == null || s.trim().isEmpty) return null;
    return s.trim();
  }

  static Future<void> setAppliedPromoCode(String? code) async {
    final prefs = await SharedPreferences.getInstance();
    if (code == null || code.trim().isEmpty) {
      await prefs.remove(_promoKey);
    } else {
      await prefs.setString(_promoKey, code.trim().toUpperCase());
    }
  }

  /// Gộp dòng nếu cùng món + cùng tuỳ chọn customize.
  static Future<void> addLine(CartLine line) async {
    final lines = await loadLines();
    final i = lines.indexWhere(
      (l) =>
          l.name == line.name &&
          l.customization == line.customization &&
          l.image == line.image &&
          l.price == line.price,
    );
    if (i >= 0) {
      lines[i] = lines[i].copyWith(quantity: lines[i].quantity + line.quantity);
    } else {
      lines.add(line);
    }
    await _saveLines(lines);
  }

  static Future<void> addMenuItem(
    MenuItemData item, {
    int quantity = 1,
    String? customization,
    String? priceOverride,
  }) async {
    await addLine(CartLine.fromMenu(
      item,
      quantity: quantity,
      customization: customization,
      priceOverride: priceOverride,
    ));
  }

  static Future<void> updateLineQuantity(String lineId, int quantity) async {
    final lines = await loadLines();
    final i = lines.indexWhere((l) => l.id == lineId);
    if (i < 0) return;
    if (quantity <= 0) {
      lines.removeAt(i);
    } else {
      lines[i] = lines[i].copyWith(quantity: quantity);
    }
    await _saveLines(lines);
  }

  static Future<void> removeLine(String lineId) async {
    final lines = await loadLines();
    lines.removeWhere((l) => l.id == lineId);
    await _saveLines(lines);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_linesKey);
    await prefs.remove(_promoKey);
    itemCountNotifier.value = 0;
  }

  static Future<int> itemCount() async {
    final lines = await loadLines();
    return lines.fold<int>(0, (a, b) => a + b.quantity);
  }
}
