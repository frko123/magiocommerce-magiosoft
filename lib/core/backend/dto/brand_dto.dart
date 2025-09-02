class BrandDto {
  final String id;
  final String name;
  final String slug;
  final String? description;
  final String? logoUrl;
  final String? website;
  final bool isActive;
  final String? createdAt;
  final String? updatedAt;

  BrandDto({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.logoUrl,
    this.website,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory BrandDto.fromJson(Map<String, dynamic> j) => BrandDto(
        id: j['id'] as String,
        name: j['name'] as String,
        slug: j['slug'] as String,
        description: j['description'] as String?,
        logoUrl: j['logo_url'] as String?,
        website: j['website'] as String?,
        isActive: (j['is_active'] as bool?) ?? true,
        createdAt: j['created_at'] as String?,
        updatedAt: j['updated_at'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'slug': slug,
        'description': description,
        'logo_url': logoUrl,
        'website': website,
        'is_active': isActive,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
