class BusinessModel {
  final String id;
  final String name;
  final bool isActive;
  final String? logoUrl;

  const BusinessModel({
    required this.id,
    required this.name,
    required this.isActive,
    this.logoUrl,
  });
}
