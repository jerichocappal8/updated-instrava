// lib/screens/wishlist_screen.dart
import 'package:flutter/material.dart';

class WishlistScreen extends StatefulWidget {
  final List<Map<String, String>>? items;

  const WishlistScreen({super.key, this.items});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  late List<Map<String, String>> _items;

  @override
  void initState() {
    super.initState();
    _items = widget.items != null ? List.from(widget.items!) : [];
  }

  void _removeAt(int index) {
    final removed = _items[index];
    setState(() => _items.removeAt(index));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${removed['title']} removed from wishlist"),
        action: SnackBarAction(
          label: "Undo",
          onPressed: () {
            setState(() => _items.insert(index, removed));
          },
        ),
      ),
    );
  }

  Future<void> _clearAll() async {
    if (_items.isEmpty) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text("Clear Wishlist"),
        content: const Text("Remove all items from your wishlist?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Clear", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() => _items.clear());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Wishlist cleared")),
      );
    }
  }

  Widget _wishlistTile(int index, ThemeData theme) {
    final item = _items[index];

    return Dismissible(
      key: ValueKey(item['id'] ?? index),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _removeAt(index),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(Icons.delete_forever, color: Colors.white, size: 28),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: item['image'] != null && item['image']!.isNotEmpty
                  ? Image.asset(item['image']!, width: 72, height: 72, fit: BoxFit.cover)
                  : Container(
                      width: 72,
                      height: 72,
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.image_not_supported, color: Colors.grey),
                    ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['title'] ?? "Unknown",
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(item['price'] ?? "",
                      style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54)),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.black45),
              onPressed: () => _removeAt(index),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState(ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border, size: 70, color: Colors.grey.shade400),
            const SizedBox(height: 20),
            Text("Your wishlist is empty",
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Text(
              "Tap the heart icon on a product to add it here.",
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text("Shop now",
                  style: theme.textTheme.labelLarge?.copyWith(color: Colors.white)),
            )
          ],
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
        title: Text("Wishlist",
            style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700, color: Colors.black87)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          if (_items.isNotEmpty)
            IconButton(
              onPressed: _clearAll,
              icon: const Icon(Icons.delete_forever_outlined, color: Colors.black45),
            )
        ],
      ),
      body: _items.isEmpty
          ? _emptyState(theme)
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 32),
              itemCount: _items.length,
              itemBuilder: (_, i) => _wishlistTile(i, theme),
            ),
    );
  }
}
