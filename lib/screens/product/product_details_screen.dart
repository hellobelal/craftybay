import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/product.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/primary_button.dart';
import 'reviews_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});
  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  static const colors = {'Black': Colors.black, 'Blue': Color(0xFF3D8FBF), 'Brown': Color(0xFF795548), 'Light Grey': Color(0xFFE0E0E0), 'Grey': Color(0xFF757575)};
  static const sizes = ['39', '40', '41', '42', '43', '44'];
  String _color = 'Blue', _size = '42';
  int _qty = 1, _img = 0;

  Widget _stepBtn(IconData i, VoidCallback t, {bool light = false}) => InkWell(
        onTap: t,
        child: Container(
          width: 26, height: 26,
          decoration: BoxDecoration(
              color: light ? AppColors.primary.withOpacity(.35) : AppColors.primary, borderRadius: BorderRadius.circular(4)),
          child: Icon(i, size: 16, color: Colors.white),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final imgs = p.images.isEmpty ? [p.thumbnail] : p.images;
    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: ListView(children: [
        Container(
          height: 230, color: AppColors.light,
          child: PageView.builder(
            itemCount: imgs.length,
            onPageChanged: (v) => setState(() => _img = v),
            itemBuilder: (_, i) => Image.network(imgs[i], fit: BoxFit.contain),
          ),
        ),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < imgs.length; i++)
            Container(margin: const EdgeInsets.all(3), width: 7, height: 7,
                decoration: BoxDecoration(shape: BoxShape.circle, color: i == _img ? AppColors.primary : Colors.grey.shade300)),
        ]),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(p.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
              _stepBtn(Icons.remove, () => setState(() => _qty = (_qty - 1).clamp(1, 99)), light: true),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text(_qty.toString().padLeft(2, '0'))),
              _stepBtn(Icons.add, () => setState(() => _qty++)),
            ]),
            Row(children: [
              const Icon(Icons.star, size: 16, color: AppColors.star),
              Text(' ${p.rating.toStringAsFixed(1)}  '),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReviewsScreen(product: p))),
                child: const Text('Reviews', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
              ),
              if (p.brand.isNotEmpty) Text('   ${p.brand}', style: const TextStyle(color: AppColors.grey)),
            ]),
            const SizedBox(height: 14),
            const Text('Color', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Wrap(spacing: 10, children: [
              for (final e in colors.entries)
                GestureDetector(
                  onTap: () => setState(() => _color = e.key),
                  child: CircleAvatar(
                    radius: 14, backgroundColor: e.value,
                    child: _color == e.key ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
                  ),
                ),
            ]),
            const SizedBox(height: 14),
            const Text('Size', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Wrap(spacing: 10, children: [
              for (final s in sizes)
                GestureDetector(
                  onTap: () => setState(() => _size = s),
                  child: Container(
                    width: 34, height: 34, alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _size == s ? AppColors.primary : Colors.white,
                      border: Border.all(color: _size == s ? AppColors.primary : Colors.grey.shade400),
                    ),
                    child: Text(s, style: TextStyle(fontSize: 12, color: _size == s ? Colors.white : AppColors.dark)),
                  ),
                ),
            ]),
            const SizedBox(height: 14),
            const Text('Description', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(p.description, style: const TextStyle(color: AppColors.grey)),
          ]),
        ),
      ]),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.primary.withOpacity(.08)),
        child: SafeArea(
          child: Row(children: [
            Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Price', style: TextStyle(color: AppColors.grey, fontSize: 12)),
              Text('\$${(p.finalPrice * _qty).toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
            ]),
            const SizedBox(width: 24),
            Expanded(
              child: PrimaryButton(
                text: 'Add To Cart',
                onTap: () {
                  context.read<CartProvider>().add(p, _qty, _color, _size);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
