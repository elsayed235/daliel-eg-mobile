part of 'notifications_widgets_imports.dart';

class NotificationsEmptyWidget extends StatelessWidget {
  final NotificationsController controller;
  const NotificationsEmptyWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(Res.emptyFolder, height: 100, width: 100, color: context.colors.primary,),
          Gaps.vGap12,
          Text(
            Translate.of(context).noNotifications,
            style: AppTextStyle.s14_w500(color: context.colors.primary),
          ),
        ],
      ),
    );
  }
}
