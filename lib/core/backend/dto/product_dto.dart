class ProductDto {
  final String id;
  final String businessId;
  final String categoryId;
  final String? brandId;
  final String name;
  final String slug;
  final String? description;
  final String? imageUrl;
  final bool isActive;
  final String? createdAt;
  final String? updatedAt;

  ProductDto({
    required this.id,
    required this.businessId,
    required this.categoryId,
    this.brandId,
    required this.name,
    required this.slug,
    this.description,
    this.imageUrl,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductDto.fromJson(Map<String, dynamic> j) => ProductDto(
        id: j['id'] as String,
        businessId: j['business_id'] as String,
        categoryId: j['category_id'] as String,
        brandId: j['brand_id'] as String?,
        name: j['name'] as String,
        slug: j['slug'] as String,
        description: j['description'] as String?,
        imageUrl: j['image_url'] as String?,
        isActive: (j['is_active'] as bool?) ?? true,
        createdAt: j['created_at'] as String?,
        updatedAt: j['updated_at'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'business_id': businessId,
        'category_id': categoryId,
        'brand_id': brandId,
        'name': name,
        'slug': slug,
        'description': description,
        'image_url': imageUrl,
        'is_active': isActive,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
