import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../widgets/state_views.dart';
import '../home/category_chip.dart';

class CategoriesScreen extends StatelessWidget {
  final bool showBack;
  const CategoriesScreen({super.key, this.showBack = false});
  @override
  Widget build(BuildContext context) {
    final p = context.watch<ProductProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Categories'), automaticallyImplyLeading: showBack),
      body: p.loading
          ? const LoadingView()
          : p.error != null
              ? ErrorView(message: p.error!, onRetry: p.loadHome)
              : GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, childAspectRatio: .8),
                  itemCount: p.categories.length,
                  itemBuilder: (_, i) => CategoryChip(category: p.categories[i]),
                ),
    );
  }
}
