import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/primary_button.dart';
import 'complete_profile_screen.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _ctrls = List.generate(4, (_) => TextEditingController());
  final _nodes = List.generate(4, (_) => FocusNode());
  Timer? _timer;
  int _left = 120;
  bool _loading = false;

  String get _code => _ctrls.map((c) => c.text).join();

  @override
  void initState() {
    super.initState();
    _start();
  }

  void _start() {
    _left = 120;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left == 0) { t.cancel(); } else if (mounted) { setState(() => _left--); }
    });
  }

  Future<void> _verify() async {
    if (_code.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter the 4 digit code')));
      return;
    }
    setState(() => _loading = true);
    final ok = await context.read<AuthProvider>().verifyOtp(_code);
    if (!mounted) return;
    setState(() => _loading = false);
    if (ok) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CompleteProfileScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Wrong or expired OTP')));
    }
  }

  Future<void> _resend() async {
    final auth = context.read<AuthProvider>();
    final r = await auth.sendOtp(auth.email);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(r.sent ? 'OTP sent again' : 'Email not sent. Demo OTP: ${r.demoCode}')));
    for (final c in _ctrls) { c.clear(); }
    _nodes.first.requestFocus();
    _start();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _ctrls) { c.dispose(); }
    for (final n in _nodes) { n.dispose(); }
    super.dispose();
  }

  Widget _box(int i) => SizedBox(
        width: 56, height: 56,
        child: TextField(
          controller: _ctrls[i],
          focusNode: _nodes[i],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(counterText: '', contentPadding: EdgeInsets.zero),
          onChanged: (v) {
            if (v.isNotEmpty && i < 3) _nodes[i + 1].requestFocus();
            if (v.isEmpty && i > 0) _nodes[i - 1].requestFocus();
            setState(() {});
          },
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              const AppLogo(),
              const SizedBox(height: 24),
              const Text('Enter OTP Code', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text('A 4 Digit OTP Code has been Sent', style: TextStyle(color: AppColors.grey)),
              if (context.watch<AuthProvider>().demoCode != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(color: AppColors.light, borderRadius: BorderRadius.circular(8)),
                  child: Text('Email service off. Demo OTP: ${context.watch<AuthProvider>().demoCode}',
                      style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                ),
              ],
              const SizedBox(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                for (var i = 0; i < 4; i++) ...[if (i > 0) const SizedBox(width: 14), _box(i)],
              ]),
              const SizedBox(height: 20),
              PrimaryButton(text: 'Next', loading: _loading, onTap: _verify),
              const SizedBox(height: 16),
              _left > 0
                  ? Text('This code will expire in ${_left}s', style: const TextStyle(color: AppColors.grey))
                  : const SizedBox.shrink(),
              TextButton(
                onPressed: _left > 0 ? null : _resend,
                child: Text('Resend Code',
                    style: TextStyle(color: _left > 0 ? AppColors.grey : AppColors.primary)),
              ),
            ]),
          ),
        ),
      );
}
