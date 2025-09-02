class BrandModel {
  final String id;
  final String name;
  final String slug;
  final String? logoUrl;
  final bool isActive;

  const BrandModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.isActive,
    this.logoUrl,
  });
}
