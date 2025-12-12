// lib/screens/product_detail_screen.dart
import 'package:flutter/material.dart';
import 'cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, String> product;

  const ProductDetailScreen({Key? key, required this.product})
      : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _qty = 1;
  bool _isFavorite = false;
  bool _showFullDesc = false;

  String get title => widget.product['title'] ?? 'Product';
  String get priceText => widget.product['price'] ?? '';
  String get image => widget.product['image'] ?? '';
  String get description => widget.product['description'] ??
      "This is a static demo product description. No database, no backend — everything is local.";

  String formattedPrice() {
    final raw = priceText.trim();
    if (raw.isEmpty) return '';
    if (raw.contains(RegExp(r'[^0-9\.,]'))) return raw;
    final normalized = raw.replaceAll(',', '');
    final value = double.tryParse(normalized);
    if (value == null) return raw;
    final intPart = value.truncate();
    final frac = ((value - intPart) * 100).round();
    final intStr = intPart
        .toString()
        .replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},');
    if (frac == 0) return '₱$intStr';
    return '₱$intStr.${frac.toString().padLeft(2, '0')}';
  }

  void _addToCart({required bool openCart}) {
    final cartItem = Map<String, dynamic>.from(widget.product);
    cartItem['qty'] = '$_qty';
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CartScreen(
          items: [cartItem],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          IconButton(
            onPressed: () => setState(() => _isFavorite = !_isFavorite),
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                key: ValueKey<bool>(_isFavorite),
                color: _isFavorite ? Colors.redAccent : Colors.black54,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  Hero(
                    tag: widget.product['id'] ?? image,
                    child: Container(
                      margin: const EdgeInsets.only(top: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 24,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: AspectRatio(
                          aspectRatio: 16 / 11,
                          child: image.isNotEmpty
                              ? Image.asset(image, fit: BoxFit.cover)
                              : Container(
                                  color: Colors.grey.shade100,
                                  child: const Center(
                                    child: Icon(Icons.image, size: 64),
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            formattedPrice(),
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 4, horizontal: 8),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.06),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.star, size: 14),
                                const SizedBox(width: 6),
                                Text(
                                  '4.8',
                                  style: theme.textTheme.bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(width: 6),
                                Text('(128)',
                                    style: theme.textTheme.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: const [
                      // Using const constructors for simple repeated pills.
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      // These are placeholders; use _AttributePill if you want non-const.
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _AttributePill(
                          label: 'Free shipping', icon: Icons.local_shipping),
                      const SizedBox(width: 10),
                      _AttributePill(
                          label: 'In stock', icon: Icons.check_circle_outline),
                      const SizedBox(width: 10),
                      _AttributePill(label: '1 year warranty', icon: Icons.verified),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Product Details',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  AnimatedCrossFade(
                    firstChild: Text(
                      description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style:
                          theme.textTheme.bodyMedium?.copyWith(color: Colors.black54),
                    ),
                    secondChild: Text(
                      description,
                      style:
                          theme.textTheme.bodyMedium?.copyWith(color: Colors.black54),
                    ),
                    crossFadeState: _showFullDesc
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 220),
                  ),
                  TextButton(
                    onPressed: () => setState(() => _showFullDesc = !_showFullDesc),
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      _showFullDesc ? 'Show less' : 'Read more',
                      style: TextStyle(color: Colors.blue.shade700),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quantity',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _QtyControl(
                            qty: _qty,
                            onChanged: (v) => setState(() => _qty = v),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Delivery',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text('2–4 business days',
                              style:
                                  theme.textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 110),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              GestureDetector(
                onTap: () => _addToCart(openCart: true),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      const Center(child: Icon(Icons.shopping_cart_outlined)),
                      if (_qty > 0)
                        Positioned(
                          right: 6,
                          top: 6,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('$_qty',
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 11)),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => _addToCart(openCart: true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.add_shopping_cart_outlined, size: 20),
                        SizedBox(width: 10),
                        Text('Add to Cart', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 112,
                height: 56,
                child: OutlinedButton(
                  onPressed: () => _addToCart(openCart: true),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.black.withOpacity(0.12)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    backgroundColor: Colors.white,
                  ),
                  child: const Text('Buy Now', style: TextStyle(fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AttributePill extends StatelessWidget {
  final String label;
  final IconData icon;

  const _AttributePill({Key? key, required this.label, required this.icon})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.black54),
          const SizedBox(width: 6),
          Text(label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.black54)),
        ],
      ),
    );
  }
}

class _QtyControl extends StatelessWidget {
  final int qty;
  final ValueChanged<int> onChanged;

  const _QtyControl({Key? key, required this.qty, required this.onChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _tinyButton(Icons.remove, () {
            final next = qty > 1 ? qty - 1 : 1;
            onChanged(next);
          }),
          Container(
            width: 56,
            alignment: Alignment.center,
            child: Text('$qty',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
          _tinyButton(Icons.add, () {
            onChanged(qty + 1);
          }),
        ],
      ),
    );
  }

  Widget _tinyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 40,
        height: 40,
        child: Center(child: Icon(icon, size: 18)),
      ),
    );
  }
}
