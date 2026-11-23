import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/notifications/data/data_sources/notifications_data_sources.dart';
import 'package:flutter_tdd/features/notifications/data/models/notify_model/notify_model.dart';
import 'package:flutter_tdd/features/notifications/domain/repository/notifications_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: NotificationsRepository)
class ImplNotificationsRepository extends NotificationsRepository {
  var dataSources = getIt<NotificationsDataSources>();

  @override
  Future<MyResult<List<NotifyModel>>> getNotifications(bool param) async {
    return await dataSources.getNotifications(param);
  }
}
