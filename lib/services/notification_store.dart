import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:Foododerapp/models/app_notification.dart';

/// Lưu thông báo trong SharedPreferences. Gọi từ checkout, chi tiết đơn, hoặc
/// `addPromo` khi bạn muốn đẩy khuyến mãi mới.
class NotificationStore {
  static const _key = 'app_notifications';
  static const _promoSeededKey = 'notif_promos_seeded';

  static Future<List<AppNotification>> loadAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw
        .map((e) => AppNotification.fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  static Future<void> _writeAll(List<AppNotification> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      list.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  static Future<void> _prepend(AppNotification n) async {
    final list = await loadAll();
    list.insert(0, n);
    await _writeAll(list);
  }

  static Future<int> unreadCount() async {
    final list = await loadAll();
    return list.where((n) => !n.read).length;
  }

  static Future<void> markRead(String id) async {
    final list = await loadAll();
    final i = list.indexWhere((n) => n.id == id);
    if (i < 0) return;
    list[i] = list[i].copyWith(read: true);
    await _writeAll(list);
  }

  static Future<void> markAllRead() async {
    final list = await loadAll();
    await _writeAll(
      list.map((n) => n.copyWith(read: true)).toList(),
    );
  }

  static Future<void> addOrderPlaced({
    required String itemName,
    required int quantity,
  }) async {
    final now = DateTime.now();
    await _prepend(
      AppNotification(
        id: '${now.millisecondsSinceEpoch}_placed',
        title: 'Đặt hàng thành công',
        body:
            '$itemName ×$quantity đã được ghi nhận. Đơn đang được chuẩn bị và giao.',
        kind: AppNotificationKind.order,
        read: false,
        createdAtIso: now.toIso8601String(),
      ),
    );
  }

  static Future<void> addOrderCompleted({required String itemName}) async {
    final now = DateTime.now();
    await _prepend(
      AppNotification(
        id: '${now.millisecondsSinceEpoch}_done',
        title: 'Đơn hàng hoàn tất',
        body:
            'Món $itemName đã được giao. Cảm ơn bạn đã đặt hàng tại FOODapp!',
        kind: AppNotificationKind.order,
        read: false,
        createdAtIso: now.toIso8601String(),
      ),
    );
  }

  /// Đẩy thông báo khuyến mãi (gọi từ admin/CMS giả lập hoặc khi có chiến dịch mới).
  static Future<void> addPromo({
    required String title,
    required String body,
    String? promoCode,
  }) async {
    final now = DateTime.now();
    await _prepend(
      AppNotification(
        id: '${now.millisecondsSinceEpoch}_promo',
        title: title,
        body: body,
        kind: AppNotificationKind.promo,
        read: false,
        createdAtIso: now.toIso8601String(),
        promoCode: promoCode,
      ),
    );
  }

  /// Một lần duy nhất: thêm vài mẫu khuyến mãi để người dùng thấy ngay trong hộp thư.
  static Future<void> seedPromoExamplesIfNeeded() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_promoSeededKey) == true) return;
    await addPromo(
      title: 'Freeship cuối tuần',
      body: 'Miễn phí giao hàng cho đơn từ 15 USD. Áp dụng Thứ 7 — Chủ nhật.',
    );
    await addPromo(
      title: 'Giảm 20% đơn đầu',
      body: 'Nhập mã khi thanh toán. Ưu đãi dành cho khách hàng mới.',
      promoCode: 'FOOD20',
    );
    await prefs.setBool(_promoSeededKey, true);
  }
}
