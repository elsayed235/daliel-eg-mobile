import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/notifications/data/models/notify_model/notify_model.dart';

abstract class NotificationsRepository {
  Future<MyResult<List<NotifyModel>>> getNotifications(bool param);

}
