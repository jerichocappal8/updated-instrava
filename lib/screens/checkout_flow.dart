// lib/screens/checkout_flow.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';
import 'home_screen.dart'; // <<< ensure HomeScreen exists

class CheckoutFlow extends StatefulWidget {
  const CheckoutFlow({super.key, required this.items});

  final List<Map<String, dynamic>> items;

  @override
  State<CheckoutFlow> createState() => _CheckoutFlowState();
}

class _CheckoutFlowState extends State<CheckoutFlow> {
  int _step = 0;
  int _selectedPayment = -1;

  final List<Map<String, String>> _paymentMethods = [
    {'label': 'VISA', 'detail': '**** **** **** 2109'},
    {'label': 'PayPal', 'detail': '****@paypal.com'},
    {'label': 'MasterCard', 'detail': '**** **** **** 8491'},
    {'label': 'Apple Pay', 'detail': '•••• •••• •••• 3321'},
  ];

  // Pale accent used across screens
  static const Color _accent = Color(0xFFFAEFB2);

  double _parsePrice(String s) {
    final nums = RegExp(r'[\d\.,]+').stringMatch(s) ?? '';
    if (nums.isEmpty) return 0.0;
    final cleaned = nums.replaceAll(',', '').replaceAll('₹', '').replaceAll('\$', '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  double _orderTotalFromList(List<Map<String, dynamic>> items) {
    double sum = 0;
    for (var it in items) {
      final price = _parsePrice(it['price']?.toString() ?? '');
      final qty = (it['qty'] is int) ? it['qty'] as int : int.tryParse('${it['qty']}') ?? 1;
      sum += price * qty;
    }
    return sum;
  }

  String _formatCurrency(double v) {
    final first = widget.items.isNotEmpty ? (widget.items.first['price']?.toString() ?? '') : '';
    if (first.contains('₹')) {
      return '₹${v.toStringAsFixed(v.truncateToDouble() == v ? 0 : 2)}';
    } else if (first.contains('\$')) {
      return '\$${v.toStringAsFixed(2)}';
    } else {
      return v.toStringAsFixed(2);
    }
  }

  void _proceedToPayment() => setState(() => _step = 1);
  void _choosePayment(int i) => setState(() => _selectedPayment = i);

  Future<void> _continuePayment() async {
    if (_selectedPayment < 0) return;
    if (!mounted) return;

    // simple progress indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    Navigator.pop(context);

    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PaymentSuccessScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // provider fallback
    List<Map<String, dynamic>> providerItems = [];
    try {
      final cartModel = Provider.of<CartModel>(context, listen: false);
      providerItems = cartModel.items;
    } catch (_) {}

    final items = widget.items.isNotEmpty ? widget.items : providerItems;
    final order = _orderTotalFromList(items);
    final shipping = (order <= 0) ? 0.0 : (order > 100 ? 0.0 : 5.0);
    final total = order + shipping;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: Text(
          _step == 0 ? 'Shopping Bag' : 'Checkout',
          style: theme.textTheme.titleLarge?.copyWith(color: Colors.black87, fontWeight: FontWeight.w700),
        ),
      ),
      body: _step == 0 ? _buildShoppingBag(context, items, order, shipping) : _buildPaymentSelection(context, order, shipping, total),
      bottomNavigationBar: _step == 0 ? _bottomSummaryBar(total, theme) : null,
    );
  }

  Widget _buildShoppingBag(BuildContext context, List<Map<String, dynamic>> items, double order, double shipping) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      children: [
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.grey.shade300),
                  const SizedBox(height: 12),
                  Text('Your cart is empty', style: theme.textTheme.titleMedium?.copyWith(color: Colors.black54)),
                ],
              ),
            ),
          ),
        ...items.map((it) {
          final qty = (it['qty'] is int) ? it['qty'] as int : int.tryParse('${it['qty']}') ?? 1;
          final price = _parsePrice(it['price']?.toString() ?? '');
          return _bagItemCard(context, it, qty, price);
        }).toList(),
        const SizedBox(height: 10),
        _promoCard(),
        const SizedBox(height: 12),
        _orderSummaryCard(order, shipping),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _bagItemCard(BuildContext context, Map<String, dynamic> it, int qty, double price) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: (it['image'] ?? '').toString().isNotEmpty
                ? Image.asset(it['image']!, width: 92, height: 72, fit: BoxFit.cover)
                : Container(width: 92, height: 72, color: Colors.grey.shade100, child: const Icon(Icons.image, color: Colors.grey)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(it['title'] ?? '', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(it['price']?.toString() ?? '', style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54)),
              const SizedBox(height: 6),
              Text('Qty $qty • Delivery by 10 May 20XX', style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54)),
            ]),
          ),
          Text(_formatCurrency(price * qty), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _promoCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: Row(children: [
        const Icon(Icons.local_offer_outlined),
        const SizedBox(width: 12),
        const Expanded(child: Text('Apply Coupons')),
        TextButton(onPressed: () {}, child: const Text('Select', style: TextStyle(color: Colors.pink)))
      ]),
    );
  }

  Widget _orderSummaryCard(double order, double shipping) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Order Payment Details', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        _rowKeyValue('Order Amounts', _formatCurrency(order)),
        const SizedBox(height: 8),
        _rowKeyValue('Convenience', 'Free', valueStyle: theme.textTheme.bodyMedium?.copyWith(color: Colors.pink)),
        const SizedBox(height: 8),
        _rowKeyValue('Delivery Fee', shipping == 0 ? 'Free' : _formatCurrency(shipping)),
        const SizedBox(height: 12),
        const Divider(),
        const SizedBox(height: 8),
        _rowKeyValue('Order Total', _formatCurrency(order + shipping), valueStyle: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text('EMI Available', style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54)),
      ]),
    );
  }

  Widget _bottomSummaryBar(double total, ThemeData theme) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SafeArea(
        top: false,
        child: Row(children: [
          Expanded(
            child: Text(_formatCurrency(total), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: _proceedToPayment,
            style: ElevatedButton.styleFrom(
              backgroundColor: _accent,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: Text('Proceed to Payment', style: theme.textTheme.labelLarge?.copyWith(color: Colors.black87)),
          )
        ]),
      ),
    );
  }

  Widget _buildPaymentSelection(BuildContext context, double order, double shipping, double total) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 14, offset: const Offset(0, 6))],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _rowKeyValue('Order', _formatCurrency(order)),
            const SizedBox(height: 8),
            _rowKeyValue('Shipping', shipping == 0 ? 'Free' : _formatCurrency(shipping)),
            const Divider(),
            _rowKeyValue('Total', _formatCurrency(total), valueStyle: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          ]),
        ),
        const SizedBox(height: 18),
        Align(alignment: Alignment.centerLeft, child: Text('Payment', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700))),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.separated(
            itemCount: _paymentMethods.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final m = _paymentMethods[i];
              final selected = i == _selectedPayment;
              return InkWell(
                onTap: () => _choosePayment(i),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: selected ? Colors.white : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: selected ? Colors.pink : Colors.transparent),
                    boxShadow: selected ? [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 6))] : null,
                  ),
                  child: Row(children: [
                    CircleAvatar(radius: 18, backgroundColor: Colors.white, child: Text(m['label']!.substring(0, 1), style: const TextStyle(fontWeight: FontWeight.bold))),
                    const SizedBox(width: 12),
                    Expanded(child: Text(m['label']!, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600))),
                    Text(m['detail'] ?? '', style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54)),
                    const SizedBox(width: 8),
                    if (selected) const Icon(Icons.check_circle, color: Colors.pink),
                  ]),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _selectedPayment < 0 ? null : _continuePayment,
            style: ElevatedButton.styleFrom(
              backgroundColor: _accent,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: Text('Continue', style: theme.textTheme.labelLarge?.copyWith(color: Colors.black87)),
          ),
        ),
      ]),
    );
  }

  Widget _rowKeyValue(String key, String value, {TextStyle? valueStyle}) {
    final theme = Theme.of(context);
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(key, style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54)),
      Text(value, style: valueStyle ?? theme.textTheme.bodyMedium?.copyWith(color: Colors.black87)),
    ]);
  }
}

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // try clearing provider cart
    try {
      final cart = Provider.of<CartModel>(context, listen: false);
      cart.clear();
    } catch (_) {}

    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
            width: 120,
            height: 120,
            decoration: const BoxDecoration(color: _CheckoutFlowState._accent, shape: BoxShape.circle),
            child: const Icon(Icons.check, size: 64, color: Colors.white),
          ),
          const SizedBox(height: 24),
          Text('Payment done successfully.', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 18)),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const HomeScreen()), (route) => false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: Colors.black12)),
            ),
            child: Text('OK', style: theme.textTheme.labelLarge?.copyWith(color: Colors.black87)),
          ),
        ]),
      ),
    );
  }
}
