import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:magiosoft_mobile/utils/icons/icon_registry.dart';
import '../../../core/theme/app_spacing.dart';
import '../../pages/home/home_model.dart';

class CategorySelector extends StatelessWidget {
  const CategorySelector({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final model = Get.find<HomeModel>();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Obx(() {
      if (model.loadingCategories.value) {
        return _ShimmerRow(isDark: isDark);
      }
      if (model.errorCategories.value != null) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.small),
          child: Text(
            'Kategoriler yüklenemedi',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isDark ? Colors.white70 : cs.error,
                ),
          ),
        );
      }
      final items = model.categories;
      if (items.isEmpty) return const SizedBox.shrink();

      final selected = model.selectedCategorySlug.value ?? '';

      return SizedBox(
        height: 42,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final c = items[i];
            final isSelected =
                (selected.isEmpty && c.slug.isEmpty) || c.slug == selected;

            return InkWell(
              onTap: () => model.selectCategory(c.slug.isEmpty ? null : c.slug),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? (isDark
                          ? cs.primary.withOpacity(.22)
                          : cs.primary.withOpacity(.15))
                      : (isDark ? Colors.white.withOpacity(.08) : cs.surface),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? (isDark
                            ? Colors.white24
                            : cs.primary.withOpacity(.45))
                        : (isDark
                            ? Colors.white12
                            : cs.outline.withOpacity(.25)),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(IconRegistry.resolve(c.iconName),
                        size: 18,
                        color: isSelected
                            ? (isDark ? Colors.white : cs.primary)
                            : (isDark ? Colors.white70 : cs.onSurfaceVariant)),
                    const SizedBox(width: 6),
                    Text(
                      c.name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? (isDark ? Colors.white : cs.onSurface)
                            : (isDark ? Colors.white : cs.onSurface),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}

class _ShimmerRow extends StatelessWidget {
  final bool isDark;
  const _ShimmerRow({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final base = isDark ? Colors.white.withOpacity(.08) : Colors.black12;
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        children: List.generate(
            4,
            (i) => Container(
                  margin: EdgeInsets.only(right: i == 3 ? 0 : 8),
                  width: 90,
                  height: 36,
                  decoration: BoxDecoration(
                    color: base,
                    borderRadius: BorderRadius.circular(20),
                  ),
                )),
      ),
    );
  }
}
