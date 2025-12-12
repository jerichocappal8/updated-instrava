// lib/screens/search_screen.dart
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchCtrl = TextEditingController();

  // --- STATIC DEMO PRODUCT LIST (NO DATABASE) ---
  final List<Map<String, String>> _allProducts = [
    {
      'title': 'Wireless Headphones',
      'price': '₱2,499',
      'image': 'assets/images/headphones.jpg'
    },
    {
      'title': 'Smart Watch Series 7',
      'price': '₱12,999',
      'image': 'assets/images/watch.jpg'
    },
    {
      'title': 'Portable Bluetooth Speaker',
      'price': '₱899',
      'image': 'assets/images/speaker.jpg'
    },
    {
      'title': '4K HD Drone Camera',
      'price': '₱4,599',
      'image': 'assets/images/drone.jpg'
    },
    {
      'title': 'Gaming Mouse RGB',
      'price': '₱799',
      'image': 'assets/images/mouse.jpg'
    },
  ];

  List<Map<String, String>> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = List.from(_allProducts);

    _searchCtrl.addListener(() {
      final query = _searchCtrl.text.toLowerCase().trim();
      setState(() {
        _filtered = _allProducts.where((p) {
          final title = p['title']!.toLowerCase();
          return title.contains(query);
        }).toList();
      });
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Search",
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            )),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Column(
        children: [
          // --- SEARCH BAR ---
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(14),
              ),
              child: TextField(
                controller: _searchCtrl,
                decoration: InputDecoration(
                  hintText: "Search products...",
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.black38,
                  ),
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),

          // --- RESULTS ---
          Expanded(
            child: _filtered.isEmpty
                ? _emptyState(theme)
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    itemCount: _filtered.length,
                    itemBuilder: (_, i) =>
                        _productResultCard(theme, _filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }

  // --- EMPTY STATE UI ---
  Widget _emptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 70, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            "No results found",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Try searching for something else.",
            style:
                theme.textTheme.bodySmall?.copyWith(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // --- PRODUCT CARD UI ---
  Widget _productResultCard(ThemeData theme, Map<String, String> product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 16,
              offset: const Offset(0, 8)),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          // Navigate to Product Detail here if needed:
          // Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Tapped ${product['title']}")),
          );
        },
        child: Row(
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
              child: Image.asset(
                product['image']!,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 14),

            // TEXT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['title']!,
                    style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700, color: Colors.black87),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product['price']!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }
}
