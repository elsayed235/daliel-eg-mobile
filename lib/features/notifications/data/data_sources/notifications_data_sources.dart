import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/notifications/data/models/notify_model/notify_model.dart';

abstract class NotificationsDataSources {
  Future<MyResult<List<NotifyModel>>> getNotifications(bool param);

  Future<MyResult<bool>> markAsRead(int notificationId);

  Future<MyResult<bool>> markAllAsRead();

  /// Turns push notifications on or off for the signed-in user.
  Future<MyResult<bool>> changeNotify({required bool enabled, required String lang});
}
