import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

/// Consistent title row for every home section.
///
/// One spacing rule for all sections: 12 above, a fixed 30dp title row (the
/// same with or without "see all"), 10 below. Section content then ends with
/// 8 (room for card shadows), so every section starts 20dp after the
/// previous one ends.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onSeeAll;
  final Widget? leading;
  final EdgeInsetsGeometry padding;

  static const double rowHeight = 30;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onSeeAll,
    this.leading,
    this.padding = const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 10),
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: padding,
      child: SizedBox(
        height: rowHeight,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 8)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s18_w700(color: colors.ink).copyWith(height: 1.2),
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s12_w400(color: colors.textColor).copyWith(height: 1.2),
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
                  minimumSize: const Size(0, rowHeight),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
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
      ),
    );
  }
}
