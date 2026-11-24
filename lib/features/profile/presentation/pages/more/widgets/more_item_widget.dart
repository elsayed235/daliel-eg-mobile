part of './more_w_imports.dart';

/// Row (reference style): line icon, label, optional value, small arrow.
class MoreItemWidget extends StatelessWidget {
  final String icon;
  final String title;
  final MoreController controller;
  final MoreTabs tab;
  final bool danger;
  final String? trailing;
  final VoidCallback? onTap;

  const MoreItemWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.controller,
    required this.tab,
    this.danger = false,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = danger ? colors.error : colors.ink;
    return InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap != null ? onTap!() : controller.getMoreItemRoot(context, tab);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(
          children: [
            AppIcon(icon, size: 21, color: fg),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title, style: AppTextStyle.s15_w500(color: fg).copyWith(height: 1.3)),
            ),
            if (trailing != null) ...[
              Text(trailing!, style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400)),
              const SizedBox(width: 8),
            ],
            if (!danger) AppIcon(AppIcons.arrowForward, size: 16, color: colors.ink),
          ],
        ),
      ),
    );
  }
}

/// Section: small grey title + white rounded container with hairline rows.
class MoreGroup extends StatelessWidget {
  final String? title;
  final List<Widget> children;

  const MoreGroup({super.key, this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final items = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) items.add(Divider(height: 1, indent: 14, endIndent: 14, color: colors.borderColor));
      items.add(children[i]);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 14, 4, 8),
            child: Text(title!, style: AppTextStyle.s14_w400(color: colors.textColor)),
          )
        else
          const SizedBox(height: 14),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(AppRadius.lg)),
          child: Column(children: items),
        ),
      ],
    );
  }
}
