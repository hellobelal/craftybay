import 'package:flutter/material.dart';
import '../data/models/category_item.dart';
import '../data/models/product.dart';
import '../data/services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final service = ProductService();
  bool loading = true;
  String? error;
  List<CategoryItem> categories = [];
  List<Product> popular = [], special = [], latest = [], banners = [];

  Future<void> loadHome() async {
    loading = true; error = null; notifyListeners();
    try {
      categories = await service.categories();
      final men = await service.byCategory('mens-shoes');
      final women = await service.byCategory('womens-shoes');
      popular = [...men]..sort((a, b) => b.rating.compareTo(a.rating));
      special = [...women];
      latest = [...men, ...women].reversed.toList();
      banners = [...men, ...women].take(5).toList();
    } catch (e) {
      error = e.toString();
    }
    loading = false; notifyListeners();
  }
}
