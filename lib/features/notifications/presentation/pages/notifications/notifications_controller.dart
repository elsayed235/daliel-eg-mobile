part of 'notifications_imports.dart';

class NotificationsController {
  final GetNotifications userNotificationsRequester = GetNotifications();

  void getNotifications(BuildContext context) {
    final auth = context.read<DeviceCubit>().state.model.auth;
    if (!auth) return;
    userNotificationsRequester.setLoadingState();
    userNotificationsRequester.request();
  }

  /// Pull-to-refresh: keeps the list on screen and completes when done.
  Future<void> refresh(BuildContext context) async {
    final auth = context.read<DeviceCubit>().state.model.auth;
    if (!auth) return;
    await userNotificationsRequester.request();
  }
}
