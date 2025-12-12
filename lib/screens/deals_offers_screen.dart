import 'package:flutter/material.dart';

class DealsOffersScreen extends StatelessWidget {
  DealsOffersScreen({super.key});

  final List<Map<String, String>> deals = [
    {
      "title": "40% OFF All Guitars",
      "desc": "Best prices of the year",
      "image": "assets/images/onboard1.png"
    },
    {
      "title": "Holiday Piano Sale",
      "desc": "Up to ₱20,000 off select models",
      "image": "assets/images/onboard2.png"
    },
    {
      "title": "DJ Gear Mega Deals",
      "desc": "Limited time only",
      "image": "assets/images/onboard3.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Deals & Offers",
            style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700, color: Colors.black87)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        separatorBuilder: (_, __) => const SizedBox(height: 18),
        itemCount: deals.length,
        itemBuilder: (context, i) {
          final d = deals[i];
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 18,
                    offset: const Offset(0, 6))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(d["image"]!,
                      height: 160, width: double.infinity, fit: BoxFit.cover),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d["title"]!,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 16)),
                      const SizedBox(height: 6),
                      Text(d["desc"]!,
                          style: const TextStyle(color: Colors.black54)),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {},
                        child: const Text("Shop Now →",
                            style: TextStyle(
                                color: Colors.pink,
                                fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
