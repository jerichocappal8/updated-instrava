// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Local (in-memory) profile fields
  final TextEditingController _nameCtrl = TextEditingController(text: 'Jordan Smith');
  final TextEditingController _emailCtrl = TextEditingController(text: 'jordan.smith@example.com');
  final TextEditingController _phoneCtrl = TextEditingController(text: '+63 912 345 6789');

  bool _editing = false;
  bool _receiveNewsletter = true;
  bool _useBiometrics = false;

  // Demo order history (no DB)
  final List<Map<String, String>> _orders = [
    {'id': 'ORD-1024', 'item': 'Wireless Headphones', 'date': 'Nov 22, 2025', 'amount': '₱2,499'},
    {'id': 'ORD-1009', 'item': 'Smart Watch Series 7', 'date': 'Oct 04, 2025', 'amount': '₱12,999'},
    {'id': 'ORD-0998', 'item': 'Portable Bluetooth Speaker', 'date': 'Sep 21, 2025', 'amount': '₱899'},
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() => _editing = !_editing);
    if (!_editing) {
      // If turning off edit mode, dismiss keyboard
      FocusScope.of(context).unfocus();
    }
  }

  void _saveProfile() {
    // All validation here is local and lightweight
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    if (name.isEmpty || email.isEmpty || !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a valid name and email.')));
      return;
    }

    setState(() => _editing = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile updated (local only)')));
  }

  void _signOut() {
    // local-only sign out simulation
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Sign out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Signed out (local only)')));
            },
            child: const Text('Sign out', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, top: 18, bottom: 8),
      child: Text(text, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
    );
  }

  Widget _profileCard(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: Colors.grey.shade100,
                child: const Icon(Icons.person, size: 36, color: Colors.grey),
              ),
              Positioned(
                right: -6,
                bottom: -6,
                child: Material(
                  elevation: 2,
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Change avatar (not implemented)')));
                    },
                    customBorder: const CircleBorder(),
                    child: const Padding(
                      padding: EdgeInsets.all(6.0),
                      child: Icon(Icons.edit, size: 16),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(_nameCtrl.text, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(_emailCtrl.text, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54)),
              const SizedBox(height: 8),
              Row(children: [
                ElevatedButton(
                  onPressed: _toggleEdit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _editing ? Colors.white : Colors.black,
                    foregroundColor: _editing ? Colors.black : Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(_editing ? 'Cancel' : 'Edit Profile'),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: _signOut,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.black.withOpacity(0.08)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Sign out', style: TextStyle(color: Colors.black87)),
                ),
              ]),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _editableFields() {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.035), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: Column(
        children: [
          TextFormField(
            controller: _nameCtrl,
            enabled: _editing,
            decoration: const InputDecoration(labelText: 'Full name', border: OutlineInputBorder(), isDense: true),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _emailCtrl,
            enabled: _editing,
            decoration: const InputDecoration(labelText: 'Email address', border: OutlineInputBorder(), isDense: true),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _phoneCtrl,
            enabled: _editing,
            decoration: const InputDecoration(labelText: 'Phone', border: OutlineInputBorder(), isDense: true),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 14),
          if (_editing)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text('Save', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _settingsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Receive newsletter'),
            subtitle: const Text('Promotions and product updates'),
            value: _receiveNewsletter,
            onChanged: (v) => setState(() => _receiveNewsletter = v),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          ),
          const Divider(height: 1),
          SwitchListTile(
            title: const Text('Use biometrics (device)'),
            subtitle: const Text('Unlock with fingerprint / face'),
            value: _useBiometrics,
            onChanged: (v) => setState(() => _useBiometrics = v),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text('Payment methods'),
            subtitle: const Text('Manage saved cards'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Manage payment methods (local demo)'))),
          ),
        ],
      ),
    );
  }

  Widget _orderItem(Map<String, String> order) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 24, backgroundColor: Colors.grey.shade100, child: const Icon(Icons.receipt_long, color: Colors.grey)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(order['item'] ?? '', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(order['date'] ?? '', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.black54)),
            ]),
          ),
          Text(order['amount'] ?? '', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
        ],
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
        title: Text('Profile', style: theme.textTheme.titleLarge?.copyWith(color: Colors.black87, fontWeight: FontWeight.w700)),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 12, bottom: 28),
        children: [
          const SizedBox(height: 6),
          _profileCard(theme),
          _sectionTitle('Account'),
          const SizedBox(height: 6),
          _editableFields(),
          _sectionTitle('Preferences'),
          const SizedBox(height: 6),
          _settingsCard(),
          _sectionTitle('Recent orders'),
          const SizedBox(height: 6),
          // orders list
          ..._orders.map((o) => _orderItem(o)).toList(),
          const SizedBox(height: 18),
        ],
      ),
    );
  }
}
