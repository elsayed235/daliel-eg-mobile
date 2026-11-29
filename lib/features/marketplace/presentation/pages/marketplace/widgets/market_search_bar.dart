import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/marketplace/marketplace_controller.dart';

/// Pill search field + filter button, the same shape as the home search bar.
/// The filter button carries a badge with the number of active filters, so a
/// filtered empty list is never mistaken for an empty marketplace.
class MarketSearchBar extends StatelessWidget {
  final MarketplaceController controller;
  final VoidCallback onFilters;

  const MarketSearchBar({super.key, required this.controller, required this.onFilters});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadowColor,
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  AppIcon(AppIcons.search, size: 19, color: colors.ink),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: controller.searchController,
                      onChanged: controller.onSearchChanged,
                      onSubmitted: (_) => controller.onSubmitSearch(),
                      textInputAction: TextInputAction.search,
                      style: AppTextStyle.s14_w500(color: colors.ink),
                      cursorColor: colors.primary,
                      // The app theme gives every field a filled, outlined box.
                      // Inside this pill that reads as a second input drawn in
                      // the first, so every part of it is switched off here.
                      decoration: InputDecoration(
                        isDense: true,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        hintText: Translate.of(context).market_search_hint,
                        hintStyle: AppTextStyle.s14_w400(color: colors.textColor),
                      ),
                    ),
                  ),
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: controller.searchController,
                    builder: (context, value, _) => value.text.isEmpty
                        ? const SizedBox(width: 4)
                        : IconButton(
                            onPressed: controller.clearSearch,
                            visualDensity: VisualDensity.compact,
                            icon: AppIcon(
                              AppIcons.closeCircle,
                              size: 17,
                              color: colors.textColor,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          _FilterButton(controller: controller, onTap: onFilters),
        ],
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  final MarketplaceController controller;
  final VoidCallback onTap;

  const _FilterButton({required this.controller, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ObsValueConsumer<RangeValues?>(
      observable: controller.priceObs,
      builder: (context, _) {
        final count = controller.activeFilterCount;
        return Material(
          color: count > 0 ? colors.primary : colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            side: count > 0 ? BorderSide.none : BorderSide(color: colors.borderColor),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            onTap: onTap,
            child: SizedBox(
              width: 46,
              height: 46,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AppIcon(
                    AppIcons.filter,
                    size: 19,
                    color: count > 0 ? Colors.white : colors.ink,
                  ),
                  if (count > 0)
                    PositionedDirectional(
                      top: 8,
                      end: 8,
                      child: Container(
                        width: 15,
                        height: 15,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: colors.surface, shape: BoxShape.circle),
                        child: Text(
                          '$count',
                          style: AppTextStyle.s8_w400(color: colors.primaryDeep)
                              .copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
