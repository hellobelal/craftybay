import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/product.dart';

class WishlistProvider extends ChangeNotifier {
  List<Product> items = [];
  bool has(int id) => items.any((e) => e.id == id);

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    items = (jsonDecode(p.getString('wishlist') ?? '[]') as List).map((e) => Product.fromJson(e)).toList();
    notifyListeners();
  }

  Future<void> toggle(Product pr) async {
    has(pr.id) ? items.removeWhere((e) => e.id == pr.id) : items.add(pr);
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString('wishlist', jsonEncode(items.map((e) => e.toJson()).toList()));
  }
}
