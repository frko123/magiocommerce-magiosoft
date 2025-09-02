class ProductVariantDto {
  final String id;
  final String productId;
  final String sku;
  final num price; // numeric(10,2)
  final int stock;
  final String? imageUrl;
  final bool isActive;
  final String? createdAt;
  final String? updatedAt;

  ProductVariantDto({
    required this.id,
    required this.productId,
    required this.sku,
    required this.price,
    required this.stock,
    this.imageUrl,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductVariantDto.fromJson(Map<String, dynamic> j) => ProductVariantDto(
        id: j['id'] as String,
        productId: j['product_id'] as String,
        sku: j['sku'] as String,
        price: (j['price'] as num),
        stock: (j['stock'] as num?)?.toInt() ?? 0,
        imageUrl: j['image_url'] as String?,
        isActive: (j['is_active'] as bool?) ?? true,
        createdAt: j['created_at'] as String?,
        updatedAt: j['updated_at'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'product_id': productId,
        'sku': sku,
        'price': price,
        'stock': stock,
        'image_url': imageUrl,
        'is_active': isActive,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
