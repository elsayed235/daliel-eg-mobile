part of "home_w_imports.dart";

/// One bottom-bar tab: icon over label; orange and bold when active.
class BuildTabIcon extends StatelessWidget {
  final int index;
  final bool active;
  final bool isFist;
  final Map<String, dynamic> data;
  final VoidCallback onTap;

  const BuildTabIcon({
    super.key,
    required this.index,
    required this.active,
    required this.data,
    required this.isFist,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final title = data["title"] as String;
    final color = active ? colors.primary : colors.textColor;
    return Semantics(
      selected: active,
      button: true,
      label: title,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(end: active ? 1 : 0),
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutBack,
                builder: (context, v, child) => Transform.scale(scale: 1 + v * 0.08, child: child),
                child: AppIcon(data["icon"] as String, size: 24, color: color),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: AppTextStyle.s12_w600(color: color).copyWith(
                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  height: 1.2,
                ),
                child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
