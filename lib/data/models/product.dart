import 'review.dart';

class Product {
  final int id;
  final String title, description, category, brand, thumbnail;
  final double price, discount, rating;
  final List<String> images;
  final List<Review> reviews;

  Product({
    required this.id, required this.title, required this.description, required this.category,
    required this.brand, required this.thumbnail, required this.price, required this.discount,
    required this.rating, required this.images, required this.reviews,
  });

  double get finalPrice => price * (1 - discount / 100);

  factory Product.fromJson(Map<String, dynamic> j) => Product(
        id: j['id'],
        title: j['title'] ?? '',
        description: j['description'] ?? '',
        category: j['category'] ?? '',
        brand: j['brand'] ?? '',
        thumbnail: j['thumbnail'] ?? '',
        price: (j['price'] ?? 0).toDouble(),
        discount: (j['discountPercentage'] ?? 0).toDouble(),
        rating: (j['rating'] ?? 0).toDouble(),
        images: List<String>.from(j['images'] ?? []),
        reviews: ((j['reviews'] ?? []) as List).map((e) => Review.fromJson(e)).toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'title': title, 'description': description, 'category': category, 'brand': brand,
        'thumbnail': thumbnail, 'price': price, 'discountPercentage': discount, 'rating': rating,
        'images': images, 'reviews': reviews.map((e) => e.toJson()).toList(),
      };
}
