part of "home_w_imports.dart";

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
    final iconColor = active ? Colors.white : colors.onInverseSurface.withOpacity(0.6);
    final icon = data["icon"];
    return Semantics(
      selected: active,
      button: true,
      label: title,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutQuint,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: active ? colors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon is IconData
                  ? Icon(icon, size: 22, color: iconColor)
                  : SvgPicture.asset(
                      icon as String,
                      height: 22,
                      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                    ),
              // Label only on the active tab.
              Flexible(
                child: AnimatedSize(
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutQuint,
                  child: active
                      ? Padding(
                          padding: const EdgeInsetsDirectional.only(start: 6),
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.s13_w500(color: Colors.white).copyWith(height: 1.2, fontWeight: FontWeight.w600),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
