import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:Foododerapp/models/app_notification.dart';
import 'package:Foododerapp/services/notification_store.dart';
import 'package:Foododerapp/theme/tokens.dart';
import 'package:Foododerapp/services/voucher_store.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  List<AppNotification> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await NotificationStore.loadAll();
    if (!mounted) return;
    setState(() {
      _items = list;
      _loading = false;
    });
  }

  Future<void> _onTapItem(AppNotification n) async {
    if (!n.read) {
      await NotificationStore.markRead(n.id);
      await _load();
    }
  }

  Future<void> _markAllRead() async {
    await NotificationStore.markAllRead();
    await _load();
  }

  String _formatTime(String iso) {
    try {
      final d = DateTime.parse(iso);
      final now = DateTime.now();
      final diff = now.difference(d);
      if (diff.inMinutes < 1) return 'Vừa xong';
      if (diff.inHours < 1) return '${diff.inMinutes} phút trước';
      if (diff.inDays < 1) return '${diff.inHours} giờ trước';
      if (diff.inDays < 7) return '${diff.inDays} ngày trước';
      return '${d.day}/${d.month}/${d.year}';
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whitesmoke,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Thông báo', style: TextStyle(color: black)),
        centerTitle: true,
        actions: [
          if (_items.any((n) => !n.read))
            TextButton(
              onPressed: _markAllRead,
              child: const Text(
                'Đọc hết',
                style: TextStyle(color: orangered200, fontWeight: FontWeight.w600),
              ),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: orangered200))
          : _items.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.notifications_none_rounded,
                            size: 64, color: Colors.grey.shade400),
                        const SizedBox(height: 16),
                        Text(
                          'Chưa có thông báo',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : RefreshIndicator(
                  color: orangered200,
                  onRefresh: _load,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    itemCount: _items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final n = _items[index];
                      return FutureBuilder<bool>(
                        future: n.promoCode == null || n.promoCode!.isEmpty
                            ? Future.value(false)
                            : VoucherStore.hasCode(n.promoCode!),
                        builder: (context, snapshot) {
                          final alreadyClaimed = snapshot.data ?? false;
                          return _NotificationTile(
                            notification: n,
                            timeLabel: _formatTime(n.createdAtIso),
                            onTap: () => _onTapItem(n),
                            alreadyClaimed: alreadyClaimed,
                            onCopyCode: n.promoCode == null
                                ? null
                                : () {
                                    Clipboard.setData(ClipboardData(text: n.promoCode!));
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Đã sao chép mã ${n.promoCode}'),
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                  },
                            onClaimVoucher: n.promoCode == null || n.promoCode!.isEmpty
                                ? null
                                : () async {
                                    final added = await VoucherStore.saveVoucher(
                                      code: n.promoCode!,
                                      title: n.title,
                                      description: n.body,
                                    );
                                    if (!context.mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(added
                                            ? 'Đã lưu voucher ${n.promoCode} vào My Voucher'
                                            : 'Voucher ${n.promoCode} đã có trong My Voucher'),
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                    await _load();
                                  },
                          );
                        },
                      );
                    },
                  ),
                ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final String timeLabel;
  final VoidCallback onTap;
  final VoidCallback? onCopyCode;
  final VoidCallback? onClaimVoucher;
  final bool alreadyClaimed;

  const _NotificationTile({
    required this.notification,
    required this.timeLabel,
    required this.onTap,
    this.onCopyCode,
    this.onClaimVoucher,
    this.alreadyClaimed = false,
  });

  @override
  Widget build(BuildContext context) {
    final isPromo = notification.kind == AppNotificationKind.promo;
    final icon = isPromo ? Icons.local_offer_rounded : Icons.restaurant_rounded;
    final iconBg = isPromo ? Colors.deepOrange.shade50 : Colors.green.shade50;
    final iconColor = isPromo ? orangered200 : const Color(0xFF2E7D32);

    return Material(
      color: notification.read
          ? Colors.white
          : Colors.orange.shade50.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(14),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: TextStyle(
                              fontWeight:
                                  notification.read ? FontWeight.w600 : FontWeight.w700,
                              fontSize: 15,
                              color: gray400,
                            ),
                          ),
                        ),
                        if (!notification.read)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: orangered200,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.body,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    if (notification.promoCode != null &&
                        notification.promoCode!.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: orangered200.withValues(alpha: 0.5)),
                            ),
                            child: Text(
                              notification.promoCode!,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: orangered200,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          if (onCopyCode != null) ...[
                            TextButton(
                              onPressed: onCopyCode,
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text('Sao chép'),
                            ),
                          ],
                          if (onClaimVoucher != null) ...[
                            ElevatedButton(
                              onPressed: alreadyClaimed ? null : onClaimVoucher,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: orangered200,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Text(alreadyClaimed ? 'Đã nhận' : 'Nhận'),
                            ),
                          ],
                        ],
                      ),
                    ],
                    const SizedBox(height: 6),
                    Text(
                      timeLabel,
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
