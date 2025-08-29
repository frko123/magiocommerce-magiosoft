// lib/core/theme/app_gradients.dart
import 'package:flutter/material.dart';

class AppGradients extends ThemeExtension<AppGradients> {
  final Gradient background;

  const AppGradients({required this.background});

  @override
  AppGradients copyWith({Gradient? background}) =>
      AppGradients(background: background ?? this.background);

  @override
  AppGradients lerp(ThemeExtension<AppGradients>? other, double t) {
    if (other is! AppGradients) return this;
    return AppGradients(
      background: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: List<Color>.generate(2, (i) =>
          Color.lerp(
            (background as LinearGradient).colors[i],
            (other.background as LinearGradient).colors[i],
            t,
          )!,
        ),
      ),
    );
  }
}
