import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/product.dart';
import '../../providers/auth_provider.dart';
import '../../providers/product_provider.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/product_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/state_views.dart';
import '../categories/categories_screen.dart';
import '../product/product_list_screen.dart';
import 'category_chip.dart';
import 'home_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _list(BuildContext c, String t, List<Product> items) =>
      Navigator.push(c, MaterialPageRoute(builder: (_) => ProductListScreen(title: t, loader: () async => items)));

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const AppBarLogo(),
        actions: [
          _circleIcon(Icons.person_outline, () {}),
          _circleIcon(Icons.call_outlined, () {}),
          _circleIcon(Icons.notifications_none, () {}),
          _circleIcon(Icons.logout, () async {
            await context.read<AuthProvider>().logout();
            if (context.mounted) Navigator.of(context).popUntil((r) => r.isFirst);
          }),
          const SizedBox(width: 8),
        ],
      ),
      body: p.loading
          ? const LoadingView()
          : p.error != null
              ? ErrorView(message: p.error!, onRetry: p.loadHome)
              : RefreshIndicator(
                  onRefresh: p.loadHome,
                  child: ListView(children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          hintText: 'Search',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: AppColors.light,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                        ),
                        onSubmitted: (q) => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => ProductListScreen(title: 'Results: $q', loader: () => p.service.search(q)))),
                      ),
                    ),
                    const SizedBox(height: 12),
                    HomeBanner(products: p.banners),
                    SectionHeader(
                        title: 'All Categories',
                        onSeeAll: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CategoriesScreen(showBack: true)))),
                    SizedBox(
                      height: 90,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemCount: p.categories.take(10).length,
                        itemBuilder: (_, i) => CategoryChip(category: p.categories[i]),
                      ),
                    ),
                    SectionHeader(title: 'Popular', onSeeAll: () => _list(context, 'Popular', p.popular)),
                    _row(context, p.popular),
                    SectionHeader(title: 'Special', onSeeAll: () => _list(context, 'Special', p.special)),
                    _row(context, p.special),
                    SectionHeader(title: 'New', onSeeAll: () => _list(context, 'New', p.latest)),
                    _row(context, p.latest),
                    const SizedBox(height: 20),
                  ]),
                ),
    );
  }

  Widget _circleIcon(IconData icon, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(left: 8),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: CircleAvatar(radius: 16, backgroundColor: AppColors.light, child: Icon(icon, size: 18, color: AppColors.grey)),
        ),
      );

  Widget _row(BuildContext context, List<Product> items) {
    final w = (MediaQuery.of(context).size.width - 32 - 20) / 3; // exactly 3 cards visible
    return SizedBox(
      height: 175,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) => ProductCard(product: items[i], width: w),
      ),
    );
  }
}
