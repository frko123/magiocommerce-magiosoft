class Profile {
final String id;
final bool isActive;
final String? firstName;
final String? lastName;
final String? displayName;
final DateTime? birthDate;
final String? phone;
final bool marketingOptIn;
Profile({
required this.id,
required this.isActive,
this.firstName,
this.lastName,
this.displayName,
this.birthDate,
this.phone,
required this.marketingOptIn,
});
factory Profile.fromJson(Map<String, dynamic> j) => Profile(
id: j['id'] as String,
isActive: (j['is_active'] as bool?) ?? true,
firstName: j['first_name'] as String?,
lastName: j['last_name'] as String?,
displayName: j['display_name'] as String?,
birthDate: j['birth_date'] != null ? DateTime.parse(j['birth_date']) : null,
phone: j['phone'] as String?,
marketingOptIn: (j['marketing_opt_in'] as bool?) ?? false,
);
Map<String, dynamic> toUpdateJson() => {
'is_active': isActive,
'first_name': firstName,
'last_name': lastName,
'birth_date': birthDate?.toIso8601String(),
'phone': phone,
'marketing_opt_in': marketingOptIn,
}..removeWhere((k, v) => v == null);
}