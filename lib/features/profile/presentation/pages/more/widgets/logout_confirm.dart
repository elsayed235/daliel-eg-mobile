part of 'more_w_imports.dart';

/// Confirmation dialog used for logout / delete / destructive actions.
///
/// A rounded white card with a tinted icon, a short title, an optional
/// message and two pill buttons (secondary "no" + primary or red "yes"),
/// animating in with a soft scale + fade. Callers keep using
/// `showCupertinoDialog(builder: (_) => ConfirmDialog(...))`; the dialog
/// brings its own look and motion.
class ConfirmDialog extends StatelessWidget {
  final VoidCallback onPressed;
  final String confirmText;

  /// Optional second line under [confirmText].
  final String? message;

  /// Red tint + trash icon for destructive actions.
  final bool danger;

  /// Overrides the default icon (svg path from AppIcons).
  final String? icon;
  final String? confirmLabel;
  final String? cancelLabel;

  const ConfirmDialog({
    super.key,
    required this.onPressed,
    required this.confirmText,
    this.message,
    this.danger = false,
    this.icon,
    this.confirmLabel,
    this.cancelLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final accent = danger ? colors.error : colors.primary;
    final tint = accent.withOpacity(0.10);
    return Dialog(
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutBack,
        builder: (context, v, child) => Opacity(
          opacity: v.clamp(0.0, 1.0),
          child: Transform.scale(scale: 0.92 + 0.08 * v, child: child),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 28, 22, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(shape: BoxShape.circle, color: tint),
                alignment: Alignment.center,
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: accent.withOpacity(0.14)),
                  alignment: Alignment.center,
                  child: AppIcon(icon ?? (danger ? AppIcons.trash : AppIcons.info), size: 26, color: accent),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                confirmText,
                textAlign: TextAlign.center,
                style: AppTextStyle.s16_w700(color: colors.ink).copyWith(height: 1.4),
              ),
              if (message != null) ...[
                const SizedBox(height: 8),
                Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.s14_w400(color: colors.textColor).copyWith(height: 1.5),
                ),
              ],
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          backgroundColor: colors.background,
                          foregroundColor: colors.ink,
                          shape: const StadiumBorder(),
                        ),
                        child: Text(cancelLabel ?? t.no, style: AppTextStyle.s15_w500(color: colors.ink)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: FilledButton(
                        onPressed: () => onPressed.call(),
                        style: FilledButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: Colors.white,
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          confirmLabel ?? t.yes,
                          style: AppTextStyle.s15_w500(color: Colors.white).copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
