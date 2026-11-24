import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';

/// Compact, friendly inline error with a retry action. Takes the same
/// height as the section it replaces so the page does not jump.
class SectionErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  final double height;
  final String? message;

  const SectionErrorView({super.key, required this.onRetry, this.height = 120, this.message});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
            child: AppIcon(AppIcons.wifiOff, color: colors.primaryDeep, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message ?? Translate.of(context).section_error,
              style: AppTextStyle.s14_w500(color: colors.ink).copyWith(height: 1.4),
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: onRetry,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(44, 40),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              foregroundColor: colors.primaryDeep,
              side: BorderSide(color: colors.primaryLight),
            ),
            icon: const AppIcon(AppIcons.refresh, size: 18),
            label: Text(Translate.of(context).tryAgain, style: AppTextStyle.s13_w500(color: colors.primaryDeep)),
          ),
        ],
      ),
    );
  }
}
