part of './more_w_imports.dart';

/// Settings row: tinted icon tile, label, direction-aware chevron.
class MoreItemWidget extends StatelessWidget {
  final String icon;
  final String title;
  final MoreController controller;
  final MoreTabs tab;
  final bool danger;

  const MoreItemWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.controller,
    required this.tab,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = danger ? colors.error : colors.ink;
    return InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        controller.getMoreItemRoot(context, tab);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: danger ? colors.error.withOpacity(0.08) : colors.primarySoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: AppIcon(icon, size: 20, color: danger ? colors.error : colors.primaryDeep),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title, style: AppTextStyle.s15_w500(color: fg).copyWith(height: 1.3)),
            ),
            if (!danger) AppIcon(AppIcons.chevronForward, color: colors.grey, size: 22),
          ],
        ),
      ),
    );
  }
}

/// Rounded card grouping rows with hairline dividers.
class MoreGroup extends StatelessWidget {
  final String? title;
  final List<Widget> children;

  const MoreGroup({super.key, this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final items = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) items.add(Divider(height: 1, indent: 64, color: colors.borderColor));
      items.add(children[i]);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 20, 4, 8),
            child: Text(title!, style: AppTextStyle.s13_w500(color: colors.textColor)),
          ),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: colors.borderColor),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }
}
