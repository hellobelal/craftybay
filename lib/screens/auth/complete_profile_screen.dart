import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/primary_button.dart';
import '../main/main_nav_screen.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});
  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _key = GlobalKey<FormState>();
  final _c = {for (var k in ['firstName', 'lastName', 'mobile', 'city', 'address']) k: TextEditingController()};
  final _labels = {'firstName': 'First Name', 'lastName': 'Last Name', 'mobile': 'Mobile', 'city': 'City', 'address': 'Shipping Address'};

  Future<void> _submit() async {
    if (!_key.currentState!.validate()) return;
    await context.read<AuthProvider>().completeProfile({for (var e in _c.entries) e.key: e.value.text.trim()});
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainNavScreen()), (_) => false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _key,
              child: Column(children: [
                const AppLogo(size: 70),
                const SizedBox(height: 12),
                const Text('Complete Profile', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                const Text('Get started with us with your details', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 20),
                for (final e in _c.entries) ...[
                  TextFormField(
                    controller: e.value,
                    maxLines: e.key == 'address' ? 3 : 1,
                    keyboardType: e.key == 'mobile' ? TextInputType.phone : TextInputType.text,
                    decoration: InputDecoration(hintText: _labels[e.key]),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                ],
                PrimaryButton(text: 'Complete', onTap: _submit),
              ]),
            ),
          ),
        ),
      );
}
