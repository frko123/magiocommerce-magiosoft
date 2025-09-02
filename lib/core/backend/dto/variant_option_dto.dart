class VariantOptionDto {
  final String id;
  final String variantId;
  final String optionName;
  final String optionValue;

  VariantOptionDto({
    required this.id,
    required this.variantId,
    required this.optionName,
    required this.optionValue,
  });

  factory VariantOptionDto.fromJson(Map<String, dynamic> j) => VariantOptionDto(
        id: j['id'] as String,
        variantId: j['variant_id'] as String,
        optionName: j['option_name'] as String,
        optionValue: j['option_value'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'variant_id': variantId,
        'option_name': optionName,
        'option_value': optionValue,
      };
}
