import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/primary_button.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _key = GlobalKey<FormState>();
  bool _loading = false;

  Future<void> _next() async {
    if (!_key.currentState!.validate()) return;
    setState(() => _loading = true);
    final r = await context.read<AuthProvider>().sendOtp(_email.text.trim());
    if (!mounted) return;
    setState(() => _loading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        duration: const Duration(seconds: 6),
        content: Text(r.sent
            ? 'OTP sent to ${_email.text.trim()}'
            : 'Email not sent (${r.error}). Demo OTP: ${r.demoCode}')));
    Navigator.push(context, MaterialPageRoute(builder: (_) => const OtpScreen()));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _key,
                child: Column(children: [
                  const AppLogo(),
                  const SizedBox(height: 24),
                  const Text('Welcome Back', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const Text('Please Enter Your Email Address', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(hintText: 'Email Address'),
                    validator: (v) => (v != null && RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v.trim()))
                        ? null : 'Enter a valid email',
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(text: 'Next', loading: _loading, onTap: _next),
                ]),
              ),
            ),
          ),
        ),
      );
}
