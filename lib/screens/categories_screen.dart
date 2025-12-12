// lib/screens/categories_screen.dart
import 'package:flutter/material.dart';

/// Single-file categories + category products + product detail screens.
/// - No database. All data in-memory.
/// - Each category has 3 demo products.
/// - Replace asset image paths with your real assets or keep placeholders.

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  static final Map<String, List<Map<String, String>>> _productsByCategory = {
    'String Instruments': [
      {
        'id': 's1',
        'title': 'Acoustic Violin Pro',
        'price': '₱8,500',
        'image': 'assets/images/onboard1.png',
        'rating': '4.7'
      },
      {
        'id': 's2',
        'title': 'Electric Cello X',
        'price': '₱22,000',
        'image': 'assets/images/onboard2.png',
        'rating': '4.6'
      },
      {
        'id': 's3',
        'title': 'Mandolin Classic',
        'price': '₱6,200',
        'image': 'assets/images/onboard3.png',
        'rating': '4.5'
      },
    ],
    'Pianos & Keyboards': [
      {
        'id': 'p1',
        'title': 'Yamaha P-125 Digital Piano',
        'price': '₱45,000',
        'image': 'assets/images/onboard1.png',
        'rating': '4.8'
      },
      {
        'id': 'p2',
        'title': 'Korg Minilogue',
        'price': '₱32,500',
        'image': 'assets/images/onboard2.png',
        'rating': '4.6'
      },
      {
        'id': 'p3',
        'title': 'Casio Privia PX-160',
        'price': '₱28,900',
        'image': 'assets/images/onboard3.png',
        'rating': '4.5'
      },
    ],
    'Percussion': [
      {
        'id': 'perc1',
        'title': 'Pearl Export Drum Kit',
        'price': '₱58,900',
        'image': 'assets/images/onboard1.png',
        'rating': '4.6'
      },
      {
        'id': 'perc2',
        'title': 'Cajon Studio',
        'price': '₱3,200',
        'image': 'assets/images/onboard2.png',
        'rating': '4.4'
      },
      {
        'id': 'perc3',
        'title': 'Bongo Duo Set',
        'price': '₱2,100',
        'image': 'assets/images/onboard3.png',
        'rating': '4.3'
      },
    ],
    'Woodwind': [
      {
        'id': 'w1',
        'title': 'Yamaha Alto Saxophone',
        'price': '₱67,000',
        'image': 'assets/images/onboard1.png',
        'rating': '4.8'
      },
      {
        'id': 'w2',
        'title': 'Buffet Clarinet',
        'price': '₱18,500',
        'image': 'assets/images/onboard2.png',
        'rating': '4.6'
      },
      {
        'id': 'w3',
        'title': 'Flute Silver Pro',
        'price': '₱9,200',
        'image': 'assets/images/onboard3.png',
        'rating': '4.5'
      },
    ],
    'DJ & Production': [
      {
        'id': 'd1',
        'title': 'Native Instruments Maschine MK3',
        'price': '₱42,500',
        'image': 'assets/images/onboard1.png',
        'rating': '4.7'
      },
      {
        'id': 'd2',
        'title': 'Pioneer DJ Controller',
        'price': '₱32,000',
        'image': 'assets/images/onboard2.png',
        'rating': '4.6'
      },
      {
        'id': 'd3',
        'title': 'Audio Interface 2x2',
        'price': '₱8,700',
        'image': 'assets/images/onboard3.png',
        'rating': '4.5'
      },
    ],
    'Guitars': [
      {
        'id': 'g1',
        'title': 'Fender Player Stratocaster',
        'price': '₱52,999',
        'image': 'assets/images/onboard1.png',
        'rating': '4.9'
      },
      {
        'id': 'g2',
        'title': 'Gibson Les Paul Standard',
        'price': '₱125,000',
        'image': 'assets/images/onboard2.png',
        'rating': '5.0'
      },
      {
        'id': 'g3',
        'title': 'Yamaha FG800 Acoustic',
        'price': '₱9,500',
        'image': 'assets/images/onboard3.png',
        'rating': '4.6'
      },
    ],
    'Studio Gear': [
      {
        'id': 'st1',
        'title': 'Studio Microphone Large Diaphragm',
        'price': '₱14,500',
        'image': 'assets/images/onboard1.png',
        'rating': '4.7'
      },
      {
        'id': 'st2',
        'title': 'Studio Monitors (Pair)',
        'price': '₱22,000',
        'image': 'assets/images/onboard2.png',
        'rating': '4.6'
      },
      {
        'id': 'st3',
        'title': 'Acoustic Foam Set',
        'price': '₱1,200',
        'image': 'assets/images/onboard3.png',
        'rating': '4.4'
      },
    ],
    'Accessories': [
      {
        'id': 'a1',
        'title': 'Instrument Cables (Pack)',
        'price': '₱850',
        'image': 'assets/images/onboard1.png',
        'rating': '4.3'
      },
      {
        'id': 'a2',
        'title': 'Guitar Picks (50 pcs)',
        'price': '₱199',
        'image': 'assets/images/onboard2.png',
        'rating': '4.2'
      },
      {
        'id': 'a3',
        'title': 'Instrument Stand',
        'price': '₱1,150',
        'image': 'assets/images/onboard3.png',
        'rating': '4.4'
      },
    ],
  };

  final List<Map<String, String>> categories = [
    {"name": "String Instruments", "icon": "🎸"},
    {"name": "Pianos & Keyboards", "icon": "🎹"},
    {"name": "Percussion", "icon": "🥁"},
    {"name": "Woodwind", "icon": "🎷"},
    {"name": "DJ & Production", "icon": "🎧"},
    {"name": "Guitars", "icon": "🎼"},
    {"name": "Studio Gear", "icon": "🎙️"},
    {"name": "Accessories", "icon": "🧩"},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Categories",
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700, color: Colors.black87)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, i) {
          final c = categories[i];
          return GestureDetector(
            onTap: () {
              final name = c['name']!;
              final products = _productsByCategory[name] ?? [];
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CategoryProductsPage(
                    categoryName: name,
                    products: products,
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 16,
                      offset: const Offset(0, 5))
                ],
              ),
              child: Row(
                children: [
                  Text(c["icon"]!, style: const TextStyle(fontSize: 26)),
                  const SizedBox(width: 16),
                  Text(c["name"]!,
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3142))),
                  const Spacer(),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black54),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Page that shows products for a single category (grid/list)
class CategoryProductsPage extends StatelessWidget {
  const CategoryProductsPage({
    super.key,
    required this.categoryName,
    required this.products,
  });

  final String categoryName;
  final List<Map<String, String>> products;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName,
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700, color: Colors.black87)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: products.isEmpty
            ? Center(
                child: Text('No products in this category',
                    style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54)),
              )
            : GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemCount: products.length,
                itemBuilder: (context, i) {
                  final p = products[i];
                  return ProductCard(
                    product: p,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailPage(product: p),
                        ),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}

/// Small product card used in category grid
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final Map<String, String> product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 4))],
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // image
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: AspectRatio(
                  aspectRatio: 1.2,
                  child: Image.asset(
                    product['image'] ?? '',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: Colors.grey.shade100,
                      child: const Center(child: Icon(Icons.image_not_supported, color: Colors.grey)),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product['title'] ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF2D3142))),
                    const SizedBox(height: 6),
                    Text(product['price'] ?? '',
                        style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFFFF6B9D), fontSize: 14)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 14, color: Colors.amber),
                        const SizedBox(width: 6),
                        Text(product['rating'] ?? '-', style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
                        const Spacer(),
                        IconButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${product['title']} added to wishlist (local demo)')),
                            );
                          },
                          icon: const Icon(Icons.favorite_border, size: 18),
                          color: Colors.black54,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        )
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

/// Full product detail page (local, no DB)
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});

  final Map<String, String> product;

  @override
  Widget build(BuildContext context) {
    final title = product['title'] ?? 'Product';
    final price = product['price'] ?? '';
    final image = product['image'] ?? '';
    final rating = product['rating'] ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(color: Colors.black87)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(image, height: 260, fit: BoxFit.cover, errorBuilder: (_, __, ___) {
              return Container(
                height: 260,
                color: Colors.grey.shade100,
                child: const Center(child: Icon(Icons.image_not_supported, size: 64, color: Colors.grey)),
              );
            }),
          ),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(price, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFFFF6B9D))),
              const SizedBox(width: 12),
              Row(children: [const Icon(Icons.star, size: 16, color: Colors.amber), const SizedBox(width: 4), Text(rating, style: const TextStyle(color: Colors.black54))]),
            ],
          ),
          const SizedBox(height: 14),
          const Text('Product Details', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text(
            'This is a demo product description. All data is local and for demonstration only. No database or backend required.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added ${product['title']} to wishlist (local demo)')));
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFDDDDDD)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Wishlist', style: TextStyle(color: Colors.black87)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${product['title']} added to cart (local demo)')));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6B9D),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Add to Cart', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
