class Product {
  final String id;
  final String name;
  final String slug;
  final String? imageUrl;
  final String categoryId;
  final String businessId;
  final String? brandId;
  final bool isActive;

  Product({
    required this.id,
    required this.name,
    required this.slug,
    required this.categoryId,
    required this.businessId,
    this.brandId,
    this.imageUrl,
    required this.isActive,
  });

  factory Product.fromJson(Map<String, dynamic> j) => Product(
    id: j['id'] as String,
    name: j['name'] as String,
    slug: j['slug'] as String,
    categoryId: j['category_id'] as String,
    businessId: j['business_id'] as String,
    brandId: j['brand_id'] as String?,
    imageUrl: j['image_url'] as String?,
    isActive: (j['is_active'] as bool?) ?? true,
  );
}
