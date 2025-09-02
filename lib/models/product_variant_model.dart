class ProductVariantModel {
  final String id;
  final String productId;
  final String sku;
  final num price;
  final int stock;
  final String? imageUrl;
  final bool isActive;

  const ProductVariantModel({
    required this.id,
    required this.productId,
    required this.sku,
    required this.price,
    required this.stock,
    required this.isActive,
    this.imageUrl,
  });

  bool get inStock => stock > 0;
  String get priceLabel => '₺${price.toStringAsFixed(2)}';
}
