import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/product.dart';

class CartItem {
  final Product product;
  int qty;
  String color, size;
  CartItem(this.product, this.qty, this.color, this.size);
  Map<String, dynamic> toJson() => {'p': product.toJson(), 'q': qty, 'c': color, 's': size};
  factory CartItem.fromJson(Map<String, dynamic> j) => CartItem(Product.fromJson(j['p']), j['q'], j['c'], j['s']);
}

class CartProvider extends ChangeNotifier {
  List<CartItem> items = [];
  double get total => items.fold(0, (s, e) => s + e.product.finalPrice * e.qty);
  int get count => items.fold(0, (s, e) => s + e.qty);

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    items = (jsonDecode(p.getString('cart') ?? '[]') as List).map((e) => CartItem.fromJson(e)).toList();
    notifyListeners();
  }

  Future<void> _save() async {
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString('cart', jsonEncode(items.map((e) => e.toJson()).toList()));
  }

  void add(Product pr, int qty, String color, String size) {
    final i = items.indexWhere((e) => e.product.id == pr.id && e.color == color && e.size == size);
    i >= 0 ? items[i].qty += qty : items.add(CartItem(pr, qty, color, size));
    _save();
  }

  void changeQty(CartItem it, int d) { it.qty = (it.qty + d).clamp(1, 99); _save(); }
  void remove(CartItem it) { items.remove(it); _save(); }
  void clear() { items.clear(); _save(); }
}
