part of 'notifications_widgets_imports.dart';

class NotificationsItem extends StatelessWidget {
  final NotifyModel model;
  final void Function()? onTap;

  const NotificationsItem({super.key, required this.model, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10).r,
        decoration: BoxDecoration(
          color: context.colors.white,
          borderRadius: BorderRadius.circular(8).r,
        ),
        child: Row(
          children: [
            Image.asset(Res.logo, height: 40, width: 40),
            Gaps.hGap10,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        model.date,
                        style: AppTextStyle.s11_w400(color: context.colors.blackOpacity),
                      ),
                    ],
                  ),
                  Gaps.vGap4,
                  Text(
                    model.text,
                    textAlign: TextAlign.start,
                    style: AppTextStyle.s14_w400(color: context.colors.textColor).copyWith(height: 1.3),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
