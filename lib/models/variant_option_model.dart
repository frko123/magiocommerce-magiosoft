class VariantOptionModel {
  final String id;
  final String variantId;
  final String name;   // e.g., Size
  final String value;  // e.g., M

  const VariantOptionModel({
    required this.id,
    required this.variantId,
    required this.name,
    required this.value,
  });
}
