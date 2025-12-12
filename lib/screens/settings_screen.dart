import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _darkMode = false;
  bool _location = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Settings",
            style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700, color: Colors.black87)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),
          _sectionTitle("Preferences"),
          _switchTile("Enable Notifications", _notifications,
              (v) => setState(() => _notifications = v)),
          _switchTile(
              "Dark Mode", _darkMode, (v) => setState(() => _darkMode = v)),
          _switchTile("Location Access", _location,
              (v) => setState(() => _location = v)),
          const SizedBox(height: 20),
          _sectionTitle("Account"),
          _arrowTile("Change Password"),
          _arrowTile("Manage Payment Methods"),
          _arrowTile("Privacy Policy"),
          _arrowTile("Terms & Conditions"),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Text(title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
    );
  }

  Widget _switchTile(String title, bool value, Function(bool) onChange) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      onChanged: onChange,
      activeColor: Colors.pink,
    );
  }

  Widget _arrowTile(String title) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$title clicked')));
      },
    );
  }
}
