import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class IconRegistry {
  static final Map<String, IconData> _map = {
    'book': HugeIcons.strokeRoundedBook02,
    'watch': HugeIcons.strokeRoundedWatch01
  };

  static IconData resolve(String? name) {
    if (name == null) return Icons.apps_rounded;
    final k = name.trim().toLowerCase();
    return _map[k] ?? Icons.apps_rounded;
  }
}
