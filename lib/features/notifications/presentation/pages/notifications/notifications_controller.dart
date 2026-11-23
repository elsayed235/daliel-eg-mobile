part of 'notifications_imports.dart';

class NotificationsController {
  final GetNotifications userNotificationsRequester = GetNotifications();

  void getNotifications(BuildContext context) async {
    var auth = context.read<DeviceCubit>().state.model.auth;
    if(!auth) return;
    userNotificationsRequester.setLoadingState();
    userNotificationsRequester.request();
  }
}
