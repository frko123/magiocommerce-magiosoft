class ProductModel {
  final String id;
  final String name;
  final String slug;
  final String categoryId;
  final String businessId;
  final String? brandId;
  final String? imageUrl;
  final bool isActive;

  // Optional: for list cards
  final num? minPrice; // filled if you join a view later

  const ProductModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.categoryId,
    required this.businessId,
    this.brandId,
    this.imageUrl,
    required this.isActive,
    this.minPrice,
  });

  String get priceLabel => minPrice == null ? '' : '₺${minPrice!.toStringAsFixed(2)}';
}
