import 'dart:convert';

import 'package:Foododerapp/models/menu_item_data.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteStore {
  static const String _storageKey = 'favorite_items';

  static final ValueNotifier<int> favoriteCountNotifier = ValueNotifier<int>(0);

  static Future<List<MenuItemData>> getItems() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_storageKey) ?? <String>[];

    final items = <MenuItemData>[];
    for (final raw in rawList) {
      try {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        items.add(MenuItemData.fromJson(map));
      } catch (_) {
        // Ignore corrupted items.
      }
    }
    return items;
  }

  static Future<void> _saveItems(List<MenuItemData> items) async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = items.map((item) => jsonEncode(item.toJson())).toList();
    await prefs.setStringList(_storageKey, rawList);
    favoriteCountNotifier.value = items.length;
  }

  static Future<bool> isFavorite(MenuItemData item) async {
    final items = await getItems();
    return items.any((element) => element.id == item.id);
  }

  static Future<bool> toggle(MenuItemData item) async {
    final items = await getItems();
    final existingIndex = items.indexWhere((element) => element.id == item.id);

    bool nowFavorite;
    if (existingIndex >= 0) {
      items.removeAt(existingIndex);
      nowFavorite = false;
    } else {
      items.insert(0, item);
      nowFavorite = true;
    }

    await _saveItems(items);
    return nowFavorite;
  }

  static Future<void> remove(MenuItemData item) async {
    final items = await getItems();
    items.removeWhere((element) => element.id == item.id);
    await _saveItems(items);
  }

  static Future<void> refreshCount() async {
    favoriteCountNotifier.value = (await getItems()).length;
  }
}
