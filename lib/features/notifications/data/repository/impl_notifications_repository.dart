import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/notifications/data/data_sources/notifications_data_sources.dart';
import 'package:flutter_tdd/features/notifications/data/models/notify_model/notify_model.dart';
import 'package:flutter_tdd/features/notifications/domain/repository/notifications_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: NotificationsRepository)
class ImplNotificationsRepository extends NotificationsRepository {
  NotificationsDataSources get dataSources => getIt<NotificationsDataSources>();

  @override
  Future<MyResult<List<NotifyModel>>> getNotifications(bool param) =>
      dataSources.getNotifications(param);

  @override
  Future<MyResult<bool>> markAsRead(int notificationId) => dataSources.markAsRead(notificationId);

  @override
  Future<MyResult<bool>> markAllAsRead() => dataSources.markAllAsRead();

  @override
  Future<MyResult<bool>> changeNotify({required bool enabled, required String lang}) =>
      dataSources.changeNotify(enabled: enabled, lang: lang);
}
