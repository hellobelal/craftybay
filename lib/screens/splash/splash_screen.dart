import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_logo.dart';
import '../auth/login_screen.dart';
import '../main/main_nav_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      final logged = context.read<AuthProvider>().loggedIn;
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => logged ? const MainNavScreen() : const LoginScreen()));
    });
  }

  @override
  Widget build(BuildContext context) => const Scaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            AppLogo(size: 120),
            SizedBox(height: 30),
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Version 1.0.0', style: TextStyle(color: Colors.grey)),
          ]),
        ),
      );
}
