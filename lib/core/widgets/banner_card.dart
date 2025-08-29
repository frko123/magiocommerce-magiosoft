// widgets/banner_card.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:magiosoft_mobile/core/constants/app_constants.dart';
import 'package:magiosoft_mobile/core/theme/app_colors.dart';
import 'package:magiosoft_mobile/core/theme/app_spacing.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/banner_item.dart';

class BannerCard extends StatelessWidget {
  final BannerItem banner;
  final bool isDark;
  final double height;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry padding;
  final double overlayOpacity;
  final BoxBorder? border;

  /// NEW: Provide zero-based [index] and [total] so we can show "x / n"
  final int? index; // zero-based
  final int? total;
  final bool showCounter;

  const BannerCard({
    super.key,
    required this.banner,
    this.isDark = true,
    this.height = 160,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.padding = const EdgeInsets.all(AppSpacing.medium),
    this.overlayOpacity = .35,
    this.border,
    this.index,
    this.total,
    this.showCounter = true,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // Resolve counter text
    final int curr = ((index ?? 0) + 1).clamp(1, 9999);
    final int tot = (total ?? 1).clamp(1, 9999);
    final String counterText = '$curr / $tot';

    return InkWell(
      onTap: () => _handleTap(banner),
      borderRadius: borderRadius,
      child: Stack(
        children: [
          // Background image + overlay
          Container(
            height: height,
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              border: border ??
                  Border.all(
                    color: isDark ? Colors.white12 : cs.outline.withOpacity(.2),
                  ),
              image: DecorationImage(
                image: NetworkImage(banner.imageUrl),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  (isDark ? Colors.black : Colors.white)
                      .withOpacity(overlayOpacity),
                  BlendMode.srcOver,
                ),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  (isDark ? Colors.black : Colors.white).withOpacity(.10),
                  (isDark ? Colors.black : Colors.white).withOpacity(.20),
                ],
              ),
            ),
            child: Padding(
              padding: padding,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: _TextBlock(
                  title: banner.title,
                  subtitle: banner.subtitle,
                  isDark: isDark,
                ),
              ),
            ),
          ),

          // Counter pill (bottom-right)
          if (showCounter)
            Align(
              alignment: Alignment.bottomRight,
              child: Semantics(
                label: 'Banner $curr of $tot',
                child: Container(
                  margin: const EdgeInsets.only(
                    right: AppSpacing.small,
                    bottom: AppSpacing.small,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.small,
                    vertical: AppSpacing.xsmall,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkSurface.withOpacity(0.8)
                        : Colors.white.withOpacity(0.85),
                    borderRadius:
                        BorderRadius.circular(AppSpacing.borderRadius),
                  ),
                  child: Text(
                    counterText,
                    style: TextStyle(
                      color: isDark ? AppColors.darkTextPrimary : cs.onSurface,
                      fontSize: AppConstants.minFontSize,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ... (rest of _handleTap and _TextBlock stays the same)
  // (keep your existing switch on BannerType)
  Future<void> _handleTap(BannerItem b) async {/* unchanged */}
  void _toast(String msg) {/* unchanged */}
}

class _TextBlock extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool isDark;
  const _TextBlock({required this.title, this.subtitle, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: isDark ? Colors.white : cs.onSurface,
                fontWeight: FontWeight.w800,
              ),
        ),
        if (subtitle != null && subtitle!.trim().isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            subtitle!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? Colors.white.withOpacity(.9)
                      : cs.onSurfaceVariant,
                ),
          ),
        ],
      ],
    );
  }
}
