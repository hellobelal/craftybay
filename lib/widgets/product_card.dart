import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../data/models/product.dart';
import '../providers/wishlist_provider.dart';
import '../screens/product/product_details_screen.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final double? width;
  const ProductCard({super.key, required this.product, this.width});
  @override
  Widget build(BuildContext context) {
    final wl = context.watch<WishlistProvider>();
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product))),
      child: Container(
        width: width,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(.08), blurRadius: 6)]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Stack(children: [
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                    color: AppColors.light, borderRadius: BorderRadius.vertical(top: Radius.circular(10))),
                child: Image.network(product.thumbnail, fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported)),
              ),
              Positioned(
                right: 4, top: 4,
                child: InkWell(
                  onTap: () => wl.toggle(product),
                  child: CircleAvatar(
                    radius: 12, backgroundColor: Colors.white,
                    child: Icon(wl.has(product.id) ? Icons.favorite : Icons.favorite_border,
                        size: 15, color: AppColors.primary),
                  ),
                ),
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(6),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: AppColors.grey)),
              const SizedBox(height: 2),
              Row(children: [
                Text('\$${product.finalPrice.toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                const Spacer(),
                const Icon(Icons.star, size: 12, color: AppColors.star),
                Text(product.rating.toStringAsFixed(1), style: const TextStyle(fontSize: 11)),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}
