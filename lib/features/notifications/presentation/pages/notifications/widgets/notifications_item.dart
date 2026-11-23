part of 'notifications_widgets_imports.dart';

class NotificationsItem extends StatelessWidget {
  final NotifyModel model;
  final void Function()? onTap;

  const NotificationsItem({super.key, required this.model, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colors.borderColor),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(color: colors.primarySoft, borderRadius: BorderRadius.circular(14)),
                child: Icon(Icons.notifications_rounded, color: colors.primary, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.text,
                      style: AppTextStyle.s14_w500(color: colors.ink).copyWith(height: 1.5),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.schedule_rounded, size: 13, color: colors.grey),
                        const SizedBox(width: 4),
                        Text(model.date, style: AppTextStyle.s12_w400(color: colors.textColor)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
