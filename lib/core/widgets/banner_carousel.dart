import 'dart:async';
import 'package:flutter/material.dart';
import 'package:magiosoft_mobile/core/theme/app_spacing.dart';
import '../../models/banner_item.dart';
import 'banner_card.dart';

class BannerCarousel extends StatefulWidget {
  final List<BannerItem> items;
  final bool isDark;
  final double height;
  final double viewportFraction;
  final bool autoPlay;
  final Duration autoPlayInterval;
  final EdgeInsetsGeometry itemPadding;
  final double borderRadius;

  const BannerCarousel({
    super.key,
    required this.items,
    this.isDark = true,
    this.height = 160,
    this.viewportFraction = 1,
    this.autoPlay = false,
    this.autoPlayInterval = const Duration(seconds: 5),
    this.itemPadding = const EdgeInsets.symmetric(horizontal: 4),
    this.borderRadius = AppSpacing.borderRadius,
  });

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  late final PageController _page;
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _page = PageController(viewportFraction: widget.viewportFraction);
    if (widget.autoPlay && widget.items.length > 1) {
      _timer = Timer.periodic(widget.autoPlayInterval, (_) {
        if (!mounted) return;
        final next = (_index + 1) % widget.items.length;
        _page.animateToPage(next,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items;
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _page,
            itemCount: items.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) => Padding(
              padding: widget.itemPadding,
              child: // widgets/banner_carousel.dart (inside itemBuilder)
                  BannerCard(
                banner: items[i],
                isDark: widget.isDark,
                height: widget.height,
                borderRadius: BorderRadius.circular(AppSpacing.borderRadius),
                index: i, // NEW
                total: items.length, // NEW
              ),
            ),
          ),
        ),
        // const SizedBox(height: 8),
        // _Dots(count: items.length, index: _index, isDark: widget.isDark),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  final int count;
  final int index;
  final bool isDark;
  const _Dots({required this.count, required this.index, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (i) => AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          height: 6,
          width: i == index ? 18 : 6,
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withOpacity(i == index ? .9 : .4)
                : Colors.black.withOpacity(i == index ? .8 : .25),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
