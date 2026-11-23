part of "home_w_imports.dart";

class BuildTabIcon extends StatelessWidget {
  final int index;
  final bool active;
  final bool isFist;
  final Map<String, dynamic> data;

  const BuildTabIcon({super.key, required this.index, required this.active, required this.data, required this.isFist});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = active ? colors.primary : colors.grey;
    return Semantics(
      selected: active,
      button: true,
      label: data["title"] as String,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: active ? colors.primarySoft : Colors.transparent,
                borderRadius: BorderRadius.circular(100),
              ),
              child: SvgPicture.asset(
                data["icon"] as String,
                height: 22,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              (data["title"]) as String,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.s11_w500(color: active ? colors.ink : colors.textColor)
                  .copyWith(fontWeight: active ? FontWeight.w700 : FontWeight.w500, height: 1.2),
            ),
          ],
        ),
      ),
    );
  }
}
