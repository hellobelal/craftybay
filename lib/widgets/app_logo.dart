import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Bag logo (from design) + "Crafty" (teal) "Bay" (orange) wordmark.
class AppLogo extends StatelessWidget {
  final double size;
  final bool showName;
  const AppLogo({super.key, this.size = 90, this.showName = true});

  @override
  Widget build(BuildContext context) => Column(mainAxisSize: MainAxisSize.min, children: [
        Image.asset('assets/images/logo.png', width: size, height: size),
        if (showName) ...[
          SizedBox(height: size * .02),
          Wordmark(fontSize: size / 4.2),
        ],
      ]);
}

class Wordmark extends StatelessWidget {
  final double fontSize;
  const Wordmark({super.key, required this.fontSize});
  @override
  Widget build(BuildContext context) => Text.rich(TextSpan(
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w700, height: 1.1),
        children: const [
          TextSpan(text: 'Crafty', style: TextStyle(color: AppColors.logoTeal)),
          TextSpan(text: 'Bay', style: TextStyle(color: AppColors.logoOrange)),
        ],
      ));
}

/// Horizontal logo used in the home app bar: small bag + wordmark.
class AppBarLogo extends StatelessWidget {
  const AppBarLogo({super.key});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Image.asset('assets/images/logo.png', width: 34, height: 34),
        const SizedBox(width: 4),
        const Wordmark(fontSize: 18),
      ]);
}
