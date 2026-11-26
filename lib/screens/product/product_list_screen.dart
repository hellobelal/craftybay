import 'package:flutter/material.dart';
import '../../data/models/product.dart';
import '../../widgets/product_card.dart';
import '../../widgets/state_views.dart';

class ProductListScreen extends StatefulWidget {
  final String title;
  final Future<List<Product>> Function() loader;
  const ProductListScreen({super.key, required this.title, required this.loader});
  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late Future<List<Product>> _f = widget.loader();
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: FutureBuilder<List<Product>>(
          future: _f,
          builder: (_, s) {
            if (s.connectionState != ConnectionState.done) return const LoadingView();
            if (s.hasError) return ErrorView(message: '${s.error}', onRetry: () => setState(() => _f = widget.loader()));
            final items = s.data!;
            if (items.isEmpty) return const Center(child: Text('No products found'));
            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, childAspectRatio: .72, crossAxisSpacing: 8, mainAxisSpacing: 8),
              itemCount: items.length,
              itemBuilder: (_, i) => ProductCard(product: items[i]),
            );
          },
        ),
      );
}
