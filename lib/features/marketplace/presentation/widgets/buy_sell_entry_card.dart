import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/app_settings_cubit/app_settings_cubit.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';

/// Home entry point into the marketplace.
///
/// Replaces the old `BuyAndSellHomeButton`, which was never mounted on any
/// screen and only showed a "coming soon" toast. Built from the home card
/// language — 24dp radius, hairline border, soft shadow, brand soft tint —
/// with two actions so both sides of the marketplace are one tap away:
/// browse (the whole card) and sell (the pill).
class BuySellEntryCard extends StatelessWidget {
  const BuySellEntryCard({super.key});

  void _browse(BuildContext context) => AutoRouter.of(context).push(const MarketplaceRoute());

  void _sell(BuildContext context) => AutoRouter.of(context).push(const AddProductRoute());

  @override
  Widget build(BuildContext context) {
    // The dashboard can switch the whole marketplace off; until the settings
    // arrive (or if they fail) the section stays visible.
    final enabled = context.watch<AppSettingsCubit>().marketplaceEnabled;
    if (!enabled) return const SizedBox.shrink();

    final colors = context.colors;
    final t = Translate.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: PressableScale(
        onTap: () => _browse(context),
        semanticLabel: t.marketplace,
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 14, 14),
          decoration: BoxDecoration(
            color: colors.primarySoft,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(color: colors.primary.withOpacity(0.28)),
            boxShadow: [
              BoxShadow(color: colors.shadowColor, blurRadius: 14, offset: const Offset(0, 5)),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: const AppIcon(AppIcons.tag, size: 22, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      t.marketplace,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s16_w700(color: colors.primaryDeep).copyWith(height: 1.2),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      t.marketplace_desc,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s12_w400(color: colors.textColor).copyWith(height: 1.3),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // The pill is the "sell" side; tapping anywhere else browses.
              Material(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  onTap: () => _sell(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppIcon(AppIcons.plus, size: 14, color: colors.primaryDeep),
                        const SizedBox(width: 5),
                        Text(
                          t.market_add_product,
                          style: AppTextStyle.s12_w500(color: colors.primaryDeep)
                              .copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
