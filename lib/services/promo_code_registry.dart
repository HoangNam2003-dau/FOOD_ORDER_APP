import 'package:Foododerapp/models/app_notification.dart';
import 'package:Foododerapp/services/notification_store.dart';

class PromoDiscount {
  /// 1–100; nếu > 0 thì ưu tiên giảm theo phần trăm.
  final int percentOff;
  /// Giảm cố định (USD), dùng khi percentOff == 0.
  final int fixedOffUsd;

  const PromoDiscount({
    this.percentOff = 0,
    this.fixedOffUsd = 0,
  });
}

/// Mã trong thông báo (promo) + mã built-in. Áp dụng trên giỏ hàng.
class PromoCodeRegistry {
  PromoCodeRegistry._();

  static const Map<String, PromoDiscount> _builtIn = {
    'FOOD20': PromoDiscount(percentOff: 20),
    'NIGHT30': PromoDiscount(percentOff: 30),
    'SAVE10': PromoDiscount(percentOff: 10),
  };

  /// Mã xuất hiện trong thông báo khuyến mãi nhưng chưa khai báo → giảm mặc định 15%.
  static const PromoDiscount _inboxDefault = PromoDiscount(percentOff: 15);

  static String _norm(String code) => code.trim().toUpperCase();

  static int discountAmountUsd(int subtotalUsd, PromoDiscount d) {
    if (subtotalUsd <= 0) return 0;
    if (d.percentOff > 0) {
      return (subtotalUsd * d.percentOff / 100).floor();
    }
    final off = d.fixedOffUsd;
    return off > subtotalUsd ? subtotalUsd : off;
  }

  /// Trả về mức giảm nếu mã hợp lệ: có trong built-in HOẶC khớp `promoCode` của thông báo loại promo.
  static Future<PromoDiscount?> resolve(String rawCode) async {
    final code = _norm(rawCode);
    if (code.isEmpty) return null;

    if (_builtIn.containsKey(code)) {
      return _builtIn[code];
    }

    final notifications = await NotificationStore.loadAll();
    for (final n in notifications) {
      if (n.kind != AppNotificationKind.promo) continue;
      final pc = n.promoCode;
      if (pc == null || pc.trim().isEmpty) continue;
      if (_norm(pc) == code) {
        return _builtIn[code] ?? _inboxDefault;
      }
    }

    return null;
  }
}
