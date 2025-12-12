import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Help & Support",
            style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700, color: Colors.black87)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _supportCard(
            icon: Icons.chat_bubble_outline,
            title: "Live Chat",
            subtitle: "Talk to our support team",
          ),
          _supportCard(
            icon: Icons.email_outlined,
            title: "Email Support",
            subtitle: "support@instruva.com",
          ),
          _supportCard(
            icon: Icons.phone_in_talk_outlined,
            title: "Call Us",
            subtitle: "+1 800 123 456",
          ),
          const SizedBox(height: 20),
          const Text(
            "FAQ",
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),
          const SizedBox(height: 12),
          _faq("How do I track my order?"),
          _faq("How do I request a refund?"),
          _faq("My item hasn’t arrived, what do I do?"),
          _faq("How do I delete my account?"),
        ],
      ),
    );
  }

  Widget _supportCard({required IconData icon, required String title, required String subtitle}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 6))
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: Colors.pink),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 16)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black54),
        ],
      ),
    );
  }

  Widget _faq(String q) {
    return ListTile(
      title: Text(q),
      trailing: const Icon(Icons.keyboard_arrow_down_rounded),
      onTap: () {
        // Example action only
      },
    );
  }
}
