import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../models/category_item.dart';
import '../models/product.dart';

class ProductService {
  List<Product> _parse(dynamic d) => (d['products'] as List).map((e) => Product.fromJson(e)).toList();

  Future<List<CategoryItem>> categories() async {
    final d = await ApiClient.get(ApiConstants.categories);
    final list = (d as List).map((e) => CategoryItem.fromJson(e)).toList();
    list.sort((a, b) {
      final ia = ApiConstants.shoeCategories.indexOf(a.slug), ib = ApiConstants.shoeCategories.indexOf(b.slug);
      return (ia < 0 ? 99 : ia).compareTo(ib < 0 ? 99 : ib);
    });
    return list;
  }

  Future<List<Product>> byCategory(String slug) async => _parse(await ApiClient.get(ApiConstants.byCategory(slug)));
  Future<List<Product>> search(String q) async => _parse(await ApiClient.get(ApiConstants.search(q)));
  Future<Product> detail(int id) async => Product.fromJson(await ApiClient.get(ApiConstants.product(id)));
}
