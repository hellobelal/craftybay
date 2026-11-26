import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/category_item.dart';
import '../../providers/product_provider.dart';
import '../product/product_list_screen.dart';

IconData categoryIcon(String slug) {
  if (slug.contains('shoe')) return Icons.snowshoeing;
  if (slug.contains('shirt') || slug.contains('dress') || slug.contains('top')) return Icons.checkroom;
  if (slug.contains('watch')) return Icons.watch;
  if (slug.contains('bag')) return Icons.shopping_bag;
  if (slug.contains('sport')) return Icons.sports_soccer;
  if (slug.contains('glass')) return Icons.visibility;
  if (slug.contains('furniture') || slug.contains('home')) return Icons.chair;
  if (slug.contains('phone') || slug.contains('laptop') || slug.contains('tablet')) return Icons.devices;
  if (slug.contains('beauty') || slug.contains('skin') || slug.contains('fragrance')) return Icons.diamond_outlined;
  if (slug.contains('groceries')) return Icons.restaurant;
  return Icons.category;
}

class CategoryChip extends StatelessWidget {
  final CategoryItem category;
  const CategoryChip({super.key, required this.category});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => ProductListScreen(
                    title: category.name,
                    loader: () => context.read<ProductProvider>().service.byCategory(category.slug)))),
        child: Container(
          width: 80,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          child: Column(children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.primary.withOpacity(.08), borderRadius: BorderRadius.circular(10)),
              child: Icon(categoryIcon(category.slug), color: AppColors.primary, size: 28),
            ),
            const SizedBox(height: 4),
            Text(category.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: AppColors.primary)),
          ]),
        ),
      );
}
