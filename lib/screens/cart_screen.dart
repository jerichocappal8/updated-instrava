// lib/screens/cart_screen.dart
import 'package:flutter/material.dart';
import 'address_edit_screen.dart';
import 'checkout_flow.dart'; // ensure this exists at lib/screens/checkout_flow.dart

class CartScreen extends StatefulWidget {
  /// items: List of Map. Each map should include:
  /// - 'title' (String)
  /// - 'price' (String) e.g. "₹1500" or "$45.00"
  /// - 'image' (String) asset path
  /// - optional 'qty' (String or int)
  const CartScreen({Key? key, required this.items}) : super(key: key);

  final List<Map<String, dynamic>> items;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late List<Map<String, dynamic>> cart;

  Map<String, String> _deliveryAddress = {
    'email': 'sample@example.com',
    'password': '',
    'pincode': '216',
    'address': "216 St Paul's Rd, London N1 2LL, UK",
    'city': 'London',
    'state': 'Select state',
    'country': 'UK',
    'bank_account': '',
    'account_holder': '',
    'ifsc': '',
  };

  @override
  void initState() {
    super.initState();
    cart = widget.items.map((e) => Map<String, dynamic>.from(e)).toList();
    for (var it in cart) {
      if (it['qty'] == null) it['qty'] = 1;
      if (it['qty'] is String) it['qty'] = int.tryParse('${it['qty']}') ?? 1;
    }
  }

  double _parsePrice(String s) {
    final nums = RegExp(r'[\d\.,]+').stringMatch(s) ?? '';
    if (nums.isEmpty) return 0.0;
    final cleaned = nums.replaceAll(',', '').replaceAll('₹', '').replaceAll('\$', '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  double get subtotal {
    double sum = 0;
    for (var it in cart) {
      final price = _parsePrice(it['price']?.toString() ?? '');
      final qty = (it['qty'] is int) ? it['qty'] as int : int.tryParse('${it['qty']}') ?? 1;
      sum += price * qty;
    }
    return sum;
  }

  void _changeQty(int index, int newQty) {
    setState(() {
      cart[index]['qty'] = newQty < 1 ? 1 : newQty;
    });
  }

  void _removeItem(int index) {
    setState(() {
      cart.removeAt(index);
    });
  }

  String _formatCurrency(double value) {
    final first = widget.items.isNotEmpty ? (widget.items.first['price']?.toString() ?? '') : '';
    if (first.contains('₹')) {
      return '₹${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2)}';
    } else if (first.contains('\$')) {
      return '\$${value.toStringAsFixed(2)}';
    } else {
      return value.toStringAsFixed(2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surface = theme.colorScheme.surface;
    final onSurface = theme.colorScheme.onSurface;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: Text('Checkout',
            style: theme.textTheme.titleLarge?.copyWith(color: Colors.black87, fontWeight: FontWeight.w700)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          children: [
            _addressCard(theme),
            const SizedBox(height: 16),
            Expanded(
              child: cart.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey.shade300),
                          const SizedBox(height: 12),
                          Text('Your cart is empty',
                              style: theme.textTheme.titleMedium?.copyWith(color: Colors.black54)),
                        ],
                      ),
                    )
                  : ListView.separated(
                      itemCount: cart.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) => _cartItem(context, index, theme),
                    ),
            ),
            const SizedBox(height: 12),
            _totalsAndCheckout(theme),
          ],
        ),
      ),
    );
  }

  Widget _addressCard(ThemeData theme) {
    return GestureDetector(
      onTap: () async {
        final result = await Navigator.push<Map<String, String>?>(
          context,
          MaterialPageRoute(builder: (_) => AddressEditScreen(initial: _deliveryAddress)),
        );
        if (result != null) setState(() => _deliveryAddress = Map<String, String>.from(result));
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.location_on_outlined, color: Colors.black54, size: 26),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Delivery Address',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text('${_deliveryAddress['address']}\nContact: ${_deliveryAddress['email']}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                ],
              ),
            ),
            IconButton(
              onPressed: () async {
                final result = await Navigator.push<Map<String, String>?>(
                  context,
                  MaterialPageRoute(builder: (_) => AddressEditScreen(initial: _deliveryAddress)),
                );
                if (result != null) setState(() => _deliveryAddress = Map<String, String>.from(result));
              },
              icon: const Icon(Icons.edit_outlined),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cartItem(BuildContext context, int index, ThemeData theme) {
    final it = cart[index];
    final title = it['title'] ?? '';
    final priceStr = it['price']?.toString() ?? '';
    final image = it['image']?.toString() ?? '';
    final qty = (it['qty'] is int) ? it['qty'] as int : int.tryParse('${it['qty']}') ?? 1;
    final price = _parsePrice(priceStr);
    final total = price * qty;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: image.isNotEmpty
                    ? Image.asset(image, width: 92, height: 72, fit: BoxFit.cover)
                    : Container(
                        width: 92,
                        height: 72,
                        color: Colors.grey.shade100,
                        child: const Icon(Icons.image, size: 36, color: Colors.grey),
                      ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text('Variations: Black • Red', style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54)),
                    const SizedBox(height: 8),
                    Text(_formatCurrency(price), style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () => _removeItem(index),
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Remove',
                  ),
                  const SizedBox(height: 4),
                  Text(_formatCurrency(total), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _compactQtyControl(qty, (v) => _changeQty(index, v)),
              Text('Total Order ($qty)', style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _compactQtyControl(int qty, ValueChanged<int> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () => onChanged(qty > 1 ? qty - 1 : 1),
            borderRadius: BorderRadius.circular(8),
            child: Container(width: 34, height: 34, alignment: Alignment.center, child: const Icon(Icons.remove)),
          ),
          Container(width: 48, alignment: Alignment.center, child: Text('$qty', style: const TextStyle(fontWeight: FontWeight.w600))),
          InkWell(
            onTap: () => onChanged(qty + 1),
            borderRadius: BorderRadius.circular(8),
            child: Container(width: 34, height: 34, alignment: Alignment.center, child: const Icon(Icons.add)),
          ),
        ],
      ),
    );
  }

  Widget _totalsAndCheckout(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Subtotal (${cart.length} item${cart.length > 1 ? 's' : ''})',
                    style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
              ),
              Text(_formatCurrency(subtotal), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: cart.isEmpty
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => CheckoutFlow(items: cart)),
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text('CHECKOUT', style: theme.textTheme.labelLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}
