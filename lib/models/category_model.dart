import 'package:flutter/material.dart';

// lib/models/category_model.dart
class CategoryModel {
  final String id;
  final String? parentId;
  final String name;
  final String slug;
  final String? imageUrl;
  final bool isActive;
  final int sortOrder;
  final String? iconName;      // string from DB
  final IconData? iconOverride; // direct IconData override (e.g., “All”)
  const CategoryModel({
    required this.id,
    required this.parentId,
    required this.name,
    required this.slug,
    required this.isActive,
    required this.sortOrder,
    this.imageUrl,
    this.iconName,
    this.iconOverride,
  });
}
