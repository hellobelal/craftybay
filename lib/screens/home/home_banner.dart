import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/product.dart';

class HomeBanner extends StatefulWidget {
  final List<Product> products;
  const HomeBanner({super.key, required this.products});
  @override
  State<HomeBanner> createState() => _HomeBannerState();
}

class _HomeBannerState extends State<HomeBanner> {
  final _c = PageController();
  int _i = 0;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_c.hasClients || widget.products.isEmpty) return;
      _c.animateToPage((_i + 1) % widget.products.length, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() { _t?.cancel(); _c.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Column(children: [
        SizedBox(
          height: 140,
          child: PageView.builder(
            controller: _c,
            itemCount: widget.products.length,
            onPageChanged: (v) => setState(() => _i = v),
            itemBuilder: (_, i) {
              final p = widget.products[i];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
                child: Row(children: [
                  Expanded(child: Image.network(p.thumbnail, fit: BoxFit.contain)),
                  Expanded(
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(p.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      Text('Save ${p.discount.toStringAsFixed(0)}%', style: const TextStyle(color: Colors.white)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)),
                        child: const Text('Buy Now', style: TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w500)),
                      ),
                    ]),
                  ),
                ]),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < widget.products.length; i++)
            Container(
              margin: const EdgeInsets.all(2), width: 7, height: 7,
              decoration: BoxDecoration(shape: BoxShape.circle, color: i == _i ? AppColors.primary : Colors.grey.shade300),
            ),
        ]),
      ]);
}
