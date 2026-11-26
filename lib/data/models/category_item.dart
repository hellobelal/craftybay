class CategoryItem {
  final String slug, name;
  CategoryItem(this.slug, this.name);
  factory CategoryItem.fromJson(Map<String, dynamic> j) => CategoryItem(j['slug'], j['name']);
}
