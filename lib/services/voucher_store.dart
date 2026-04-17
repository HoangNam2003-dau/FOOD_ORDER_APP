import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:Foododerapp/models/voucher_model.dart';

class VoucherStore {
  static const _key = 'saved_vouchers';

  static Future<List<VoucherModel>> loadAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw
        .map((e) => VoucherModel.fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  static Future<void> _writeAll(List<VoucherModel> vouchers) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      vouchers.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  static Future<int> count() async {
    final vouchers = await loadAll();
    return vouchers.length;
  }

  static Future<bool> hasCode(String code) async {
    final vouchers = await loadAll();
    return vouchers.any((v) => v.code.toLowerCase() == code.toLowerCase());
  }

  static Future<bool> saveVoucher({
    required String code,
    required String title,
    required String description,
  }) async {
    final normalized = code.trim();
    if (normalized.isEmpty) return false;

    final vouchers = await loadAll();
    final exists = vouchers.any((v) => v.code.toLowerCase() == normalized.toLowerCase());
    if (exists) return false;

    vouchers.insert(
      0,
      VoucherModel(
        code: normalized,
        title: title,
        description: description,
        savedAtIso: DateTime.now().toIso8601String(),
      ),
    );
    await _writeAll(vouchers);
    return true;
  }
}
