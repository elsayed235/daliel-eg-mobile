part of 'notifications_widgets_imports.dart';

class NotificationsItem extends StatelessWidget {
  final NotifyModel model;
  final void Function()? onTap;

  const NotificationsItem({super.key, required this.model, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    // Unread rows get the brand tint, a heavier text weight and a dot, so the
    // list answers "what's new?" at a glance.
    final unread = !model.isRead;
    return Material(
      color: unread ? colors.primarySoft : colors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: unread ? colors.primary.withOpacity(0.28) : colors.borderColor,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: unread ? colors.primary : colors.primarySoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: AppIcon(
                  AppIcons.bell,
                  color: unread ? Colors.white : colors.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.text,
                      style: AppTextStyle.s14_w500(color: colors.ink).copyWith(
                        height: 1.5,
                        fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        AppIcon(AppIcons.clock, size: 13, color: colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            NotifyDate.format(model.date, context),
                            style: AppTextStyle.s12_w400(color: colors.textColor),
                          ),
                        ),
                        // Tells the user the row leads somewhere.
                        if (model.hasTarget)
                          AppIcon(AppIcons.chevronForward, size: 14, color: colors.textColor),
                      ],
                    ),
                  ],
                ),
              ),
              if (unread) ...[
                const SizedBox(width: 8),
                Container(
                  width: 9,
                  height: 9,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The server sends an ISO-8601 round-trip date ("O"), which is unreadable as
/// is. This turns it into "منذ ٣ ساعات" style relative text, falling back to
/// the raw string if it ever arrives in another shape.
class NotifyDate {
  NotifyDate._();

  static String format(String raw, BuildContext context) =>
      RelativeDate.format(raw, context);
}
