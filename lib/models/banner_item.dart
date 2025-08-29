import 'package:flutter/foundation.dart';

/// What action this banner performs.
enum BannerType { category, product, externalUrl, deeplink, none }

@immutable
class BannerItem {
  final String id;
  final String title;
  final String? subtitle;
  final String imageUrl;

  final BannerType type;

  // Optional payloads (only one is typically used based on [type])
  final String? categoryId;
  final String? productId;
  final String? externalUrl;   // http(s)
  final String? deeplinkRoute; // e.g. '/promo', '/search?q=…'

  // Optional ops fields (useful for scheduling/sorting/per-tenant control)
  final bool isActive;
  final int sortOrder;
  final DateTime? startsAt;
  final DateTime? endsAt;

  const BannerItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.subtitle,
    this.type = BannerType.none,
    this.categoryId,
    this.productId,
    this.externalUrl,
    this.deeplinkRoute,
    this.isActive = true,
    this.sortOrder = 0,
    this.startsAt,
    this.endsAt,
  });

  BannerItem copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? imageUrl,
    BannerType? type,
    String? categoryId,
    String? productId,
    String? externalUrl,
    String? deeplinkRoute,
    bool? isActive,
    int? sortOrder,
    DateTime? startsAt,
    DateTime? endsAt,
  }) {
    return BannerItem(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      imageUrl: imageUrl ?? this.imageUrl,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      productId: productId ?? this.productId,
      externalUrl: externalUrl ?? this.externalUrl,
      deeplinkRoute: deeplinkRoute ?? this.deeplinkRoute,
      isActive: isActive ?? this.isActive,
      sortOrder: sortOrder ?? this.sortOrder,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
    );
  }

  /// Basic active window check (optional use in UI)
  bool get isWithinWindow {
    final now = DateTime.now();
    if (!isActive) return false;
    if (startsAt != null && now.isBefore(startsAt!)) return false;
    if (endsAt != null && now.isAfter(endsAt!)) return false;
    return true;
  }

  // ---------- Serialization (handy for Supabase/JSON) ----------
  factory BannerItem.fromJson(Map<String, dynamic> j) {
    return BannerItem(
      id: j['id'] as String,
      title: j['title'] as String,
      subtitle: j['subtitle'] as String?,
      imageUrl: j['image_url'] as String,
      type: _typeFromString(j['type'] as String?),
      categoryId: j['category_id'] as String?,
      productId: j['product_id'] as String?,
      externalUrl: j['external_url'] as String?,
      deeplinkRoute: j['deeplink_route'] as String?,
      isActive: (j['is_active'] as bool?) ?? true,
      sortOrder: (j['sort_order'] as int?) ?? 0,
      startsAt: j['starts_at'] != null ? DateTime.tryParse(j['starts_at']) : null,
      endsAt: j['ends_at'] != null ? DateTime.tryParse(j['ends_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'image_url': imageUrl,
      'type': describeEnum(type),
      'category_id': categoryId,
      'product_id': productId,
      'external_url': externalUrl,
      'deeplink_route': deeplinkRoute,
      'is_active': isActive,
      'sort_order': sortOrder,
      'starts_at': startsAt?.toIso8601String(),
      'ends_at': endsAt?.toIso8601String(),
    }..removeWhere((_, v) => v == null);
  }

  static BannerType _typeFromString(String? s) {
    switch ((s ?? '').toLowerCase()) {
      case 'category': return BannerType.category;
      case 'product': return BannerType.product;
      case 'externalurl': // tolerant
      case 'external_url': return BannerType.externalUrl;
      case 'deeplink': return BannerType.deeplink;
      default: return BannerType.none;
    }
  }
}
