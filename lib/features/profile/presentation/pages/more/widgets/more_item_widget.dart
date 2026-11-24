part of './more_w_imports.dart';

/// Plain row (reference style): line icon, label, optional trailing value.
class MoreItemWidget extends StatelessWidget {
  final String icon;
  final String title;
  final MoreController controller;
  final MoreTabs tab;
  final bool danger;
  final String? trailing;

  const MoreItemWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.controller,
    required this.tab,
    this.danger = false,
    this.trailing,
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Row(
          children: [
            AppIcon(icon, size: 22, color: fg),
            const SizedBox(width: 16),
            Expanded(
              child: Text(title, style: AppTextStyle.s15_w500(color: fg).copyWith(height: 1.3)),
            ),
            if (trailing != null)
              Text(trailing!, style: AppTextStyle.s14_w400(color: colors.textColor)),
          ],
        ),
      ),
    );
  }
}

/// A section of rows; sections are separated by a thin grey band.
class MoreGroup extends StatelessWidget {
  final String? title;
  final List<Widget> children;
  final bool band;

  const MoreGroup({super.key, this.title, required this.children, this.band = true});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (band) Container(height: 8, color: colors.background),
        const SizedBox(height: 6),
        ...children,
        const SizedBox(height: 6),
      ],
    );
  }
}
