class CategoryDto {
  final String id;
  final String? parentId;
  final String name;
  final String slug;
  final String? description;
  final String? iconName;
  final String? imageUrl;
  final int? sortOrder;
  final bool isActive;
  final String? createdAt;
  final String? updatedAt;

  CategoryDto({
    required this.id,
    required this.parentId,
    required this.name,
    required this.slug,
    this.description,
    this.iconName,
    this.imageUrl,
    this.sortOrder,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryDto.fromJson(Map<String, dynamic> j) => CategoryDto(
        id: j['id'] as String,
        parentId: j['parent_id'] as String?,
        name: j['name'] as String,
        slug: j['slug'] as String,
        description: j['description'] as String?,
        iconName: j['icon_name'] as String?,
        imageUrl: j['image_url'] as String?,
        sortOrder: (j['sort_order'] as num?)?.toInt(),
        isActive: (j['is_active'] as bool?) ?? true,
        createdAt: j['created_at'] as String?,
        updatedAt: j['updated_at'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'parent_id': parentId,
        'name': name,
        'slug': slug,
        'description': description,
        'icon_name': iconName,
        'image_url': imageUrl,
        'sort_order': sortOrder,
        'is_active': isActive,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
