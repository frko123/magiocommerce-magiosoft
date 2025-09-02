class BusinessDto {
  final String id;
  final String name;
  final String? taxNumber;
  final String? contactEmail;
  final String? contactPhone;
  final String? address;
  final String? bankAccount;
  final String? logoUrl;
  final bool isActive;
  final String? createdAt;
  final String? updatedAt;

  BusinessDto({
    required this.id,
    required this.name,
    this.taxNumber,
    this.contactEmail,
    this.contactPhone,
    this.address,
    this.bankAccount,
    this.logoUrl,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory BusinessDto.fromJson(Map<String, dynamic> j) => BusinessDto(
        id: j['id'] as String,
        name: j['name'] as String,
        taxNumber: j['tax_number'] as String?,
        contactEmail: j['contact_email'] as String?,
        contactPhone: j['contact_phone'] as String?,
        address: j['address'] as String?,
        bankAccount: j['bank_account'] as String?,
        logoUrl: j['logo_url'] as String?,
        isActive: (j['is_active'] as bool?) ?? true,
        createdAt: j['created_at'] as String?,
        updatedAt: j['updated_at'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'tax_number': taxNumber,
        'contact_email': contactEmail,
        'contact_phone': contactPhone,
        'address': address,
        'bank_account': bankAccount,
        'logo_url': logoUrl,
        'is_active': isActive,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
