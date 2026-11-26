class ApiConstants {
  // Public REST API (change this one line to switch backend)
  static const baseUrl = 'https://dummyjson.com';
  static const categories = '/products/categories';
  static String byCategory(String slug) => '/products/category/$slug?limit=30';
  static String search(String q) => '/products/search?q=$q&limit=30';
  static String product(int id) => '/products/$id';
  // Shoe related categories shown first
  static const shoeCategories = ['mens-shoes', 'womens-shoes', 'sports-accessories'];
}
