import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';
import 'package:flutter_tdd/core/widgets/sections/section_error_view.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_cat_model/product_cat_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/get_products_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/requesters/get_product_cats_requester.dart';

/// Marketplace categories (Departments) as the same pill chips as the home
/// screen, with one difference that matters: the disc always shows the image
/// the admin uploaded. There is no local icon table here — a new department
/// gets its look from the dashboard, not from a new app release.
class ProductCatChips extends StatelessWidget {
  final GetProductCatsRequester requester;
  final String? selectedId;
  final ValueChanged<String?> onSelect;

  const ProductCatChips({
    super.key,
    required this.requester,
    required this.selectedId,
    required this.onSelect,
  });

  static const double height = 42;

  @override
  Widget build(BuildContext context) {
    final lang = currentLang();
    return SizedBox(
      height: height,
      child: RequesterConsumer<List<ProductCatModel>>(
        requester: requester,
        successBuilder: (context, data, isLoading) {
          // The tree's own "all" entry would duplicate the chip we add first.
          final cats = data.where((e) => !e.isAll).toList();
          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: cats.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              if (index == 0) {
                return _Chip(
                  label: Translate.of(context).market_all,
                  selected: selectedId == null,
                  disc: const AppIcon(AppIcons.grid, size: 16, color: Colors.white),
                  onTap: () => onSelect(null),
                );
              }
              final cat = cats[index - 1];
              return _Chip(
                label: cat.name(lang),
                selected: selectedId == cat.id,
                disc: CachedImage(
                  width: 19,
                  height: 19,
                  url: cat.img ?? '',
                  fit: BoxFit.contain,
                  haveRadius: false,
                  zoomImage: false,
                  bgColor: Colors.transparent,
                  placeHolder: AppIcon(AppIcons.tag, size: 15, color: context.colors.primary),
                ),
                onTap: () => onSelect(cat.id),
              );
            },
          );
        },
        failureBuilder: (context, error, callback) =>
            SectionErrorView(onRetry: callback, height: height),
        loadingBuilder: (context) => BaseShimmerWidget(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            physics: const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) =>
                SkeletonBox(width: i == 0 ? 72 : 104, height: height, radius: AppRadius.pill),
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Widget disc;
  final bool selected;
  final VoidCallback onTap;

  const _Chip({
    required this.label,
    required this.disc,
    required this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return PressableScale(
      onTap: onTap,
      semanticLabel: label,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(6, 6, 16, 6),
        decoration: BoxDecoration(
          color: selected ? colors.inverseSurface : colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: selected ? null : Border.all(color: colors.borderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? Colors.white.withOpacity(0.12) : colors.primarySoft,
                shape: BoxShape.circle,
              ),
              child: disc,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              maxLines: 1,
              style: AppTextStyle.s13_w500(
                color: selected ? colors.onInverseSurface : colors.ink,
              ).copyWith(fontWeight: FontWeight.w600, height: 1.2),
            ),
          ],
        ),
      ),
    );
  }
}
