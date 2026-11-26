import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final bool loading;
  const PrimaryButton({super.key, required this.text, this.onTap, this.loading = false});
  @override
  Widget build(BuildContext context) => ElevatedButton(
        onPressed: loading ? null : onTap,
        child: loading
            ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
            : Text(text),
      );
}
