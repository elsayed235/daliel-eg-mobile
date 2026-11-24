import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

/// Consistent title row for every home section.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onSeeAll;
  final Widget? leading;
  final EdgeInsetsGeometry padding;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onSeeAll,
    this.leading,
    // Spacing rhythm: every home section = header (10 top, 10 below) +
    // content + ~14 bottom (room for card shadows), so sections sit ~24px apart.
    this.padding = const EdgeInsetsDirectional.fromSTEB(16, 10, 8, 10),
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 8)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.s18_w700(color: colors.ink).copyWith(height: 1.3),
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.s12_w400(color: colors.textColor).copyWith(height: 1.4),
                  ),
              ],
            ),
          ),
          if (onSeeAll != null)
            TextButton(
              onPressed: onSeeAll,
              style: TextButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: colors.primaryDeep,
                minimumSize: const Size(44, 40),
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    Translate.of(context).seeAll,
                    style: AppTextStyle.s12_w500(color: colors.primaryDeep),
                  ),
                  const SizedBox(width: 2),
                  AppIcon(AppIcons.chevronForward, size: 15, color: colors.primaryDeep),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
