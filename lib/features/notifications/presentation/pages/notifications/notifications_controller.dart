part of 'notifications_imports.dart';

class NotificationsController {
  final GetNotifications userNotificationsRequester = GetNotifications();

  NotificationsRepository get _repository => getIt<NotificationsRepository>();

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

  int get unreadCount =>
      userNotificationsRequester.data?.where((e) => !e.isRead).length ?? 0;

  /// Opens what the notification is about, and marks it read on the way.
  ///
  /// The row flips to "read" immediately and only flips back if the call
  /// fails, so a slow network never makes the tap feel broken.
  Future<void> onTap(BuildContext context, NotifyModel model) async {
    if (!model.isRead) _markAsRead(model);
    final placeId = model.placeId;
    final productId = model.productId;
    if (placeId != null) {
      AutoRouter.of(context).push(PlaceDetailsRoute(id: placeId, isMyPlace: false));
    } else if ((productId ?? '').isNotEmpty) {
      AutoRouter.of(context).push(ProductDetailsRoute(id: productId!));
    }
  }

  Future<void> _markAsRead(NotifyModel model) async {
    model.isRead = true;
    _emitCurrent();
    final result = await _repository.markAsRead(model.id);
    result.when(
      isSuccess: (_) {},
      isError: (_) {
        model.isRead = false;
        _emitCurrent();
      },
    );
  }

  Future<void> markAllAsRead(BuildContext context) async {
    final items = userNotificationsRequester.data;
    if (items == null || items.every((e) => e.isRead)) return;
    final previous = items.map((e) => e.isRead).toList();
    for (final item in items) {
      item.isRead = true;
    }
    _emitCurrent();
    final result = await _repository.markAllAsRead();
    result.when(
      isSuccess: (_) {},
      isError: (error) {
        for (var i = 0; i < items.length; i++) {
          items[i].isRead = previous[i];
        }
        _emitCurrent();
        AppSnackBar.showSimpleToast(msg: error.message);
      },
    );
  }

  void _emitCurrent() {
    final items = userNotificationsRequester.data;
    if (items != null) userNotificationsRequester.emitList(List.of(items));
  }
}
