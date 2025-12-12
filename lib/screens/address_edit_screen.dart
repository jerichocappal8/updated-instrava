// lib/screens/address_edit_screen.dart
import 'package:flutter/material.dart';

class AddressEditScreen extends StatefulWidget {
  final Map<String, String>? initial;
  const AddressEditScreen({Key? key, this.initial}) : super(key: key);

  @override
  State<AddressEditScreen> createState() => _AddressEditScreenState();
}

class _AddressEditScreenState extends State<AddressEditScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController emailCtrl;
  late final TextEditingController passwordCtrl;
  late final TextEditingController pincodeCtrl;
  late final TextEditingController addressCtrl;
  late final TextEditingController cityCtrl;
  String stateValue = '';
  late final TextEditingController countryCtrl;
  late final TextEditingController bankAccCtrl;
  late final TextEditingController accHolderCtrl;
  late final TextEditingController ifscCtrl;

  final List<String> _states = [
    'Select state',
    'Delhi',
    'Karnataka',
    'Maharashtra',
    'Tamil Nadu',
    'Other'
  ];

  @override
  void initState() {
    super.initState();
    final init = widget.initial ?? {};
    emailCtrl = TextEditingController(text: init['email'] ?? '');
    passwordCtrl = TextEditingController(text: init['password'] ?? '');
    pincodeCtrl = TextEditingController(text: init['pincode'] ?? '');
    addressCtrl = TextEditingController(text: init['address'] ?? '');
    cityCtrl = TextEditingController(text: init['city'] ?? '');
    stateValue = init['state'] ?? _states[0];
    countryCtrl = TextEditingController(text: init['country'] ?? '');
    bankAccCtrl = TextEditingController(text: init['bank_account'] ?? '');
    accHolderCtrl = TextEditingController(text: init['account_holder'] ?? '');
    ifscCtrl = TextEditingController(text: init['ifsc'] ?? '');
  }

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    pincodeCtrl.dispose();
    addressCtrl.dispose();
    cityCtrl.dispose();
    countryCtrl.dispose();
    bankAccCtrl.dispose();
    accHolderCtrl.dispose();
    ifscCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final result = <String, String>{
      'email': emailCtrl.text.trim(),
      'password': passwordCtrl.text,
      'pincode': pincodeCtrl.text.trim(),
      'address': addressCtrl.text.trim(),
      'city': cityCtrl.text.trim(),
      'state': stateValue,
      'country': countryCtrl.text.trim(),
      'bank_account': bankAccCtrl.text.trim(),
      'account_holder': accHolderCtrl.text.trim(),
      'ifsc': ifscCtrl.text.trim(),
    };

    Navigator.pop(context, result);
  }

  InputDecoration _fieldDecoration(String label, {Widget? suffix}) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      isDense: true,
      suffix: suffix,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const contentPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 12);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: Text('Edit Address',
            style: theme.textTheme.titleLarge?.copyWith(color: Colors.black87, fontWeight: FontWeight.w700)),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.only(top: 16, left: 20, right: 20, bottom: 28),
          children: [
            Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.grey.shade100,
                    backgroundImage: const AssetImage('assets/images/onboard1.png'),
                  ),
                  Positioned(
                    right: -6,
                    bottom: -6,
                    child: Material(
                      elevation: 2,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          // no-op for demo; ideally open image picker
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(6.0),
                          child: Icon(Icons.edit, size: 16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Personal details header
            Text('Personal Details',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),

            Padding(
              padding: contentPadding,
              child: TextFormField(
                controller: emailCtrl,
                decoration: _fieldDecoration('Email Address'),
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter email';
                  // very small email check
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v.trim())) return 'Enter a valid email';
                  return null;
                },
              ),
            ),

            Padding(
              padding: contentPadding,
              child: TextFormField(
                controller: passwordCtrl,
                obscureText: true,
                decoration: _fieldDecoration(
                  'Password',
                  suffix: GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Change Password'),
                          content: const Text('Password change flow (simulated).'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))
                          ],
                        ),
                      );
                    },
                    child: const Text('Change', style: TextStyle(color: Colors.pink)),
                  ),
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Enter password' : null,
              ),
            ),

            const SizedBox(height: 18),
            const Divider(height: 1),
            const SizedBox(height: 18),

            // Business address header
            Text('Business Address',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),

            Padding(
              padding: contentPadding,
              child: TextFormField(
                controller: pincodeCtrl,
                decoration: _fieldDecoration('Pincode'),
                keyboardType: TextInputType.number,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter pincode' : null,
              ),
            ),

            Padding(
              padding: contentPadding,
              child: TextFormField(
                controller: addressCtrl,
                decoration: _fieldDecoration('Address'),
                maxLines: 2,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter address' : null,
              ),
            ),

            Padding(
              padding: contentPadding,
              child: TextFormField(
                controller: cityCtrl,
                decoration: _fieldDecoration('City'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter city' : null,
              ),
            ),

            Padding(
              padding: contentPadding,
              child: DropdownButtonFormField<String>(
                value: stateValue.isEmpty ? _states[0] : stateValue,
                items: _states.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (v) => setState(() => stateValue = v ?? _states[0]),
                decoration: _fieldDecoration('State'),
                validator: (v) => (v == null || v == _states[0]) ? 'Select state' : null,
              ),
            ),

            Padding(
              padding: contentPadding,
              child: TextFormField(
                controller: countryCtrl,
                decoration: _fieldDecoration('Country'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter country' : null,
              ),
            ),

            const SizedBox(height: 18),
            const Divider(height: 1),
            const SizedBox(height: 18),

            // Bank account header
            Text('Bank Account Details',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),

            Padding(
              padding: contentPadding,
              child: TextFormField(
                controller: bankAccCtrl,
                decoration: _fieldDecoration('Bank Account Number'),
                keyboardType: TextInputType.number,
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter account number' : null,
              ),
            ),

            Padding(
              padding: contentPadding,
              child: TextFormField(
                controller: accHolderCtrl,
                decoration: _fieldDecoration("Account Holder's Name"),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter name' : null,
              ),
            ),

            Padding(
              padding: contentPadding,
              child: TextFormField(
                controller: ifscCtrl,
                decoration: _fieldDecoration('IFSC Code'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter IFSC' : null,
              ),
            ),

            const SizedBox(height: 20),

            // Save button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: Text('Save',
                      style: theme.textTheme.labelLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
                ),
              ),
            ),

            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}
