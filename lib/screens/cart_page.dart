import 'package:flutter/material.dart';

import 'package:Foododerapp/models/cart_line.dart';
import 'package:Foododerapp/services/cart_store.dart';
import 'package:Foododerapp/services/promo_code_registry.dart';
import 'package:Foododerapp/services/voucher_store.dart';
import 'package:Foododerapp/models/voucher_model.dart';
import 'package:Foododerapp/screens/checkout_page.dart';
import 'package:Foododerapp/theme/tokens.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<CartLine> _lines = [];
  final _promoController = TextEditingController();
  String? _appliedPromo;
  PromoDiscount? _appliedDiscountRule;
  bool _loading = true;

  int get _subtotal =>
      _lines.fold<int>(0, (a, b) => a + b.lineTotalUsd);

  int get _discountUsd {
    if (_appliedDiscountRule == null || _appliedPromo == null) return 0;
    return PromoCodeRegistry.discountAmountUsd(_subtotal, _appliedDiscountRule!);
  }

  int get _grandTotal => (_subtotal - _discountUsd).clamp(0, 1 << 30);

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final lines = await CartStore.loadLines();
    final savedPromo = await CartStore.loadAppliedPromoCode();
    PromoDiscount? rule;
    if (savedPromo != null && savedPromo.isNotEmpty) {
      rule = await PromoCodeRegistry.resolve(savedPromo);
    }
    if (!mounted) return;
    setState(() {
      _lines = lines;
      _appliedPromo = rule != null ? savedPromo : null;
      _appliedDiscountRule = rule;
      if (_appliedPromo != null) {
        _promoController.text = _appliedPromo!;
      }
      _loading = false;
    });
    await CartStore.refreshItemCountNotifier();
  }

  Future<void> _applyPromo() async {
    final vouchers = await VoucherStore.loadAll();
    if (!mounted) return;

    if (vouchers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Bạn chưa có voucher nào trong My Voucher.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final options = <_VoucherOption>[];
    for (final voucher in vouchers) {
      final rule = await PromoCodeRegistry.resolve(voucher.code);
      if (rule != null) {
        options.add(_VoucherOption(voucher: voucher, rule: rule));
      }
    }

    if (!mounted) return;
    if (options.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Hiện chưa có voucher hợp lệ để áp dụng.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final selected = await showModalBottomSheet<_VoucherOption>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return SafeArea(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 44,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(99),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Chọn mã giảm giá',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Bạn đang có ${options.length} voucher có thể áp dụng.',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 14),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(sheetContext).size.height * 0.65,
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: options.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final option = options[index];
                        final selectedNow = _appliedPromo?.toUpperCase() == option.voucher.code.toUpperCase();
                        return Material(
                          color: selectedNow ? Colors.orange.shade50 : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => Navigator.pop(sheetContext, option),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: selectedNow ? orangered200 : Colors.grey.shade300,
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.orange.shade50,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(Icons.local_offer_rounded, color: orangered200),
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
                                                option.voucher.title,
                                                style: const TextStyle(fontWeight: FontWeight.w700),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                              decoration: BoxDecoration(
                                                color: Colors.orange.shade100,
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Text(
                                                option.voucher.code,
                                                style: const TextStyle(
                                                  color: orangered200,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          option.voucher.description,
                                          style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          _discountLabel(option.rule),
                                          style: TextStyle(
                                            color: Colors.green.shade700,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    if (selected == null) return;

    await CartStore.setAppliedPromoCode(selected.voucher.code);
    _promoController.text = selected.voucher.code;
    if (!mounted) return;
    setState(() {
      _appliedPromo = selected.voucher.code.toUpperCase();
      _appliedDiscountRule = selected.rule;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã áp dụng mã ${selected.voucher.code.toUpperCase()}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }


  String _discountLabel(PromoDiscount discount) {
    if (discount.percentOff > 0) {
      return 'Giảm ${discount.percentOff}%';
    }
    if (discount.fixedOffUsd > 0) {
      return 'Giảm \$${discount.fixedOffUsd} USD';
    }
    return 'Voucher khả dụng';
  }

  Future<void> _removePromo() async {
    await CartStore.setAppliedPromoCode(null);
    _promoController.clear();
    setState(() {
      _appliedPromo = null;
      _appliedDiscountRule = null;
    });
  }

  Future<void> _setQty(CartLine line, int q) async {
    await CartStore.updateLineQuantity(line.id, q);
    await _load();
  }

  Future<void> _removeLine(CartLine line) async {
    await CartStore.removeLine(line.id);
    await _load();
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
        title: const Text('Giỏ hàng', style: TextStyle(color: black)),
        centerTitle: true,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: orangered200))
          : _lines.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart_outlined,
                            size: 72, color: Colors.grey.shade400),
                        const SizedBox(height: 16),
                        Text(
                          'Giỏ hàng trống',
                          style: TextStyle(
                            fontSize: 17,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Thêm món từ trang chi tiết để xem ở đây.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  ),
                )
              : Column(
                  children: [
                    Expanded(
                      child: RefreshIndicator(
                        color: orangered200,
                        onRefresh: _load,
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                          children: [
                            ..._lines.map((line) => _CartLineTile(
                                  line: line,
                                  onQty: _setQty,
                                  onRemove: () => _removeLine(line),
                                )),
                            const SizedBox(height: 8),
                            _promoSection(),
                            const SizedBox(height: 12),
                            _totalsCard(),
                          ],
                        ),
                      ),
                    ),
                    _checkoutBar(context),
                  ],
                ),
    );
  }

  Widget _promoSection() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mã giảm giá',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'Nhấn Áp dụng để chọn trực tiếp voucher đang có trong My Voucher.',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 10),
          InkWell(
            onTap: _applyPromo,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _appliedPromo != null ? Colors.orange.shade200 : Colors.transparent,
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.card_giftcard, color: orangered200),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _appliedPromo != null
                          ? 'Đã chọn: $_appliedPromo'
                          : 'Chưa chọn voucher',
                      style: TextStyle(
                        color: _appliedPromo != null ? Colors.black87 : Colors.grey.shade700,
                        fontWeight: _appliedPromo != null ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                  Text(
                    'Áp dụng',
                    style: TextStyle(
                      color: Colors.orange.shade800,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.keyboard_arrow_right_rounded, color: orangered200),
                ],
              ),
            ),
          ),
          if (_appliedPromo != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green.shade600, size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Đang dùng: $_appliedPromo • ${_discountLabel(_appliedDiscountRule!)}',
                    style: TextStyle(
                      color: Colors.green.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _removePromo,
                  child: const Text('Gỡ mã'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _totalsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _totalRow('Tạm tính', _subtotal),
          if (_discountUsd > 0) ...[
            const SizedBox(height: 8),
            _totalRow('Giảm giá', -_discountUsd, valueColor: Colors.green.shade700),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tổng cộng',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              Text(
                '\$$_grandTotal USD',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: orangered200,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _totalRow(String label, int amountUsd, {Color? valueColor}) {
    final sign = amountUsd < 0 ? '-' : '';
    final v = amountUsd.abs();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade700)),
        Text(
          '$sign\$$v USD',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: valueColor ?? gray400,
          ),
        ),
      ],
    );
  }

  Widget _checkoutBar(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 8,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _lines.isEmpty
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CheckoutPage(
                            lines: List<CartLine>.from(_lines),
                            subtotalUsd: _subtotal,
                            discountUsd: _discountUsd,
                            appliedPromoCode: _appliedPromo,
                          ),
                        ),
                      ).then((_) => _load());
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: orangered200,
                disabledBackgroundColor: Colors.grey.shade300,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Thanh toán',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class _VoucherOption {
  final VoucherModel voucher;
  final PromoDiscount rule;

  const _VoucherOption({
    required this.voucher,
    required this.rule,
  });
}

class _CartLineTile extends StatelessWidget {
  final CartLine line;
  final void Function(CartLine line, int qty) onQty;
  final VoidCallback onRemove;

  const _CartLineTile({
    required this.line,
    required this.onQty,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              line.image,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                if (line.customization != null &&
                    line.customization!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    line.customization!,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
                const SizedBox(height: 6),
                Text(
                  '${line.price} × ${line.quantity} = \$${line.lineTotalUsd} USD',
                  style: const TextStyle(
                    color: orangered200,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _qtyBtn(Icons.remove, () => onQty(line, line.quantity - 1)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        '${line.quantity}',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                    _qtyBtn(Icons.add, () => onQty(line, line.quantity + 1)),
                    const Spacer(),
                    IconButton(
                      onPressed: onRemove,
                      icon: const Icon(Icons.delete_outline, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onPressed) {
    return Material(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 20),
        ),
      ),
    );
  }
}
